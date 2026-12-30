
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="">
<link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans+Arabic:wght@400;500;600;700&amp;display=swap" rel="stylesheet">
<title>Tujar Document Details – Record Manager</title>

<style id="tujar-toast-styles">
#tujarToastHost{position:fixed;right:18px;bottom:18px;z-index:2147483647;display:flex;flex-direction:column;gap:8px;max-width:min(380px,calc(100vw - 36px));pointer-events:none}
.tujar-toast{padding:11px 15px;border-radius:12px;background:#1f2937;color:#fff;box-shadow:0 8px 28px #0003;font:600 13px/1.5 "IBM Plex Sans Arabic",sans-serif;opacity:0;transform:translateY(10px);transition:opacity .2s,transform .2s;pointer-events:none;overflow-wrap:anywhere}
.tujar-toast.show{opacity:1;transform:translateY(0)}
.tujar-toast.success{background:#087b58}.tujar-toast.error{background:#b42318}.tujar-toast.info{background:#344054}
@media(max-width:600px){#tujarToastHost{right:12px;bottom:12px;left:12px;max-width:none}.tujar-toast{text-align:center}}
</style>
<script id="tujar-toast-system">
(function(){
  function toastNotify(message){
    var host=document.getElementById('tujarToastHost');
    if(!host){host=document.createElement('div');host.id='tujarToastHost';host.setAttribute('aria-live','polite');host.setAttribute('aria-atomic','false');document.body.appendChild(host);}
    var msg=String(message==null?'':message).trim();
    if(!msg)return;
    var kind=/could not|failed|error|invalid|not saved|unavailable|no file|enter|required|check your|please/i.test(msg)?'error':(/saved|success|copied|created|uploaded|removed|connected|ready/i.test(msg)?'success':'info');
    var item=document.createElement('div');item.className='tujar-toast '+kind;item.textContent=msg;host.appendChild(item);
    requestAnimationFrame(function(){item.classList.add('show');});
    window.setTimeout(function(){item.classList.remove('show');window.setTimeout(function(){item.remove();},250);},2600);
  }
  window.toastNotify=toastNotify;
  window.alert=toastNotify;
})();
function toastNotify(message){window.toastNotify(message);}
</script>

<style>
:root{--blue:#3158f5;--purple:#5538ed;--ink:#1d2939;--muted:#667085;--line:#e4e7ec;--bg:#f3f6fa;--green:#07966f;--gold:#f4b400}
*{box-sizing:border-box}body{margin:0;background:var(--bg);font-family:"IBM Plex Sans Arabic",sans-serif;color:var(--ink)}
button,input,select,textarea{font:inherit;font-family:"IBM Plex Sans Arabic",sans-serif}*{font-family:"IBM Plex Sans Arabic",sans-serif}button{cursor:pointer;border:0}
.topbar{position:sticky;top:0;z-index:5;background:#fff;border-bottom:1px solid var(--line);display:flex;align-items:center;gap:10px;padding:12px 18px;flex-wrap:wrap;box-shadow:0 2px 8px #1018280a}
.brand{font-weight:800;color:#147b68;margin-right:auto}.pill,.btn{border-radius:13px;padding:11px 15px;font-weight:700;display:inline-flex;align-items:center;gap:8px;text-decoration:none}
.btn-primary{background:linear-gradient(110deg,var(--blue),var(--purple));color:#fff}.btn-green{background:var(--green);color:#fff}.btn-light{background:#f2f4f7;color:#344054}.btn-gold{background:#fff7df;color:#7a4b00;border:1px solid #f5d36b}
.langs{display:flex;background:#f2f4f7;border-radius:22px;padding:3px}.langs button{padding:8px 12px;border-radius:18px;background:transparent;color:#475467}.langs button.active{background:#fff;box-shadow:0 1px 4px #0002}
.wrap{max-width:1500px;margin:24px auto;padding:0 18px}.hero,.section,.preview-card{background:#fff;border:1px solid var(--line);border-radius:25px;padding:26px;margin-bottom:20px;box-shadow:0 2px 4px #1018280a}
.hero{display:flex;align-items:center;justify-content:space-between;gap:18px;flex-wrap:wrap}.hero h1{font-size:23px;margin:0 0 8px}.muted{color:var(--muted);font-size:14px;line-height:1.6}
.section h2{font-size:18px;margin:0 0 22px;padding-bottom:14px;border-bottom:1px solid #eef0f3}.section h2:before{content:"";display:inline-block;width:10px;height:10px;border-radius:50%;background:var(--blue);margin-right:10px}
.grid{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:18px}.field label{display:block;font-size:14px;font-weight:700;margin:0 0 8px;color:#344054}.field input,.field select,.field textarea{width:100%;border:1px solid #d0d5dd;border-radius:14px;background:#fbfcfd;padding:14px 15px;min-height:52px;color:#101828;outline:none}.field input:focus,.field select:focus,.field textarea:focus{border-color:#8298ff;box-shadow:0 0 0 3px #3158f51a}
.full{grid-column:1/-1}.goldbox{border:2px solid #f0b900;background:#fffbee;border-radius:18px;padding:18px}.goldbox input{background:#fff7d6;border:2px solid #efb800}
.subgrid{display:grid;grid-template-columns:1fr 1fr;gap:16px}.status-row{display:grid;grid-template-columns:1fr 1fr;gap:20px;align-items:center}.status-preview{border:1px solid var(--line);border-radius:18px;padding:24px;text-align:center;background:#fbfcfe}.status-chip{display:inline-block;border-radius:20px;padding:8px 18px;font-weight:800;background:#e8fbf5;color:#087b5a}
.actions{display:flex;gap:10px;flex-wrap:wrap;margin-top:20px}.record-list{display:grid;gap:9px}.record{display:flex;justify-content:space-between;gap:12px;align-items:center;padding:13px;border:1px solid var(--line);border-radius:14px;background:#fff}.record small{color:var(--muted)}
.hidden{display:none!important}.share-top{text-align:center;color:#137b68;font-weight:800;margin:0 0 18px}.preview-layout{max-width:1000px;margin:24px auto;display:grid;grid-template-columns:280px 1fr;gap:22px;direction:rtl}.steps,.preview-card{background:#fff;border-radius:22px;box-shadow:0 5px 25px #1018280b;padding:25px}.steps{height:max-content}.step{padding:12px 0;border-bottom:1px solid #f0f1f3;font-weight:700}.step:last-child{border:0}.tick{color:#07835e;font-size:22px;margin-left:8px}.preview-card h2{font-weight:500;font-size:23px;margin:0 0 10px}.preview-grid{display:grid;grid-template-columns:1fr 1fr;gap:24px 30px;margin:30px 0}.pv-label{color:#8a929d;font-size:13px;margin-bottom:7px}.pv-value{font-size:17px;line-height:1.5;word-break:break-word}.pv-item{min-width:0}.pv-status{display:flex;gap:8px;flex-wrap:wrap}.pv-status span{border-radius:20px;background:#e9fbf4;color:#087b5a;padding:6px 13px;font-weight:700}.preview-actions{display:grid;grid-template-columns:1fr 1fr;gap:12px;margin-top:28px}.preview-actions a,.preview-actions button{border-radius:10px;padding:15px;text-align:center;font-weight:700;text-decoration:none}.official{background:#009b7b;color:white}.reverify{background:#f2f4f7;color:#344054}.notice{font-size:12px;color:#8a5a00;background:#fff8e7;border:1px solid #f3dda3;padding:10px 12px;border-radius:10px;margin-top:18px;line-height:1.5}
footer{text-align:center;color:#98a2b3;font-size:12px;padding:22px}
@media(max-width:850px){.grid{grid-template-columns:repeat(2,minmax(0,1fr))}.preview-layout{grid-template-columns:1fr}.steps{order:2}.preview-grid{gap:18px}}
@media(max-width:600px){.wrap{padding:0 10px;margin:14px auto}.topbar{padding:9px;gap:6px}.topbar .btn{padding:9px 10px;font-size:12px}.brand{width:100%;margin:0}.hero,.section{padding:18px;border-radius:18px}.grid,.subgrid,.status-row,.preview-grid,.preview-actions{grid-template-columns:1fr}.field.full{grid-column:auto}.preview-layout{padding:0 10px;margin:14px auto}.preview-card,.steps{padding:18px}.preview-card h2{font-size:20px}.pv-value{font-size:16px}}
@media print{.topbar,.steps,.preview-actions,.notice,footer{display:none!important}body{background:#fff}.preview-layout{display:block;margin:0;max-width:none}.preview-card{box-shadow:none;border:0}}

/* Compact Firebase save control in the main page top bar */
.fb-save-mini{width:220px;height:80px;flex:0 0 220px;display:grid;grid-template-columns:32px 1fr;grid-template-rows:42px 20px;align-items:center;column-gap:8px;padding:6px 9px;background:linear-gradient(135deg,#f5f8ff,#effcf8);border:1px solid #cbd8f2;border-radius:13px;box-shadow:0 4px 14px #3158f51a;}
.fb-save-mini-orbit{width:30px;height:30px;position:relative;border-radius:50%;grid-row:1;grid-column:1;}
.fb-save-mini-orbit:before,.fb-save-mini-orbit:after,.fb-save-mini-orbit span{content:"";position:absolute;border-radius:50%;box-sizing:border-box;border:3px solid transparent;inset:0;border-top-color:#1768ed;border-right-color:#1768ed;animation:fbMiniSpin 1.4s linear infinite;filter:drop-shadow(0 0 3px #1768ed66)}
.fb-save-mini-orbit:after{inset:6px;border-top-color:#10b981;border-right-color:#10b981;border-bottom-color:#10b981;animation:fbMiniSpinBack 1.1s linear infinite}
.fb-save-mini-orbit span{inset:12px;border-width:2px;border-color:transparent #ef3340 #ef3340 transparent;animation:fbMiniSpin .85s linear infinite}
.fb-save-mini-button{height:38px;min-width:0;padding:5px 8px;border-radius:9px;background:linear-gradient(110deg,#3158f5,#5538ed);color:#fff;font-size:11px;font-weight:800;line-height:1.15;grid-row:1;grid-column:2;white-space:normal}
.fb-save-mini small{grid-column:1/3;grid-row:2;text-align:center;color:#53647b;font-size:10px;line-height:1.2;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.fb-save-mini.is-saving{border-color:#7ba6ff;box-shadow:0 0 0 3px #3158f51a,0 5px 18px #3158f52b}
.fb-save-mini.is-saving .fb-save-mini-button{background:linear-gradient(110deg,#087bda,#07966f)}
.fb-save-mini.is-done{background:linear-gradient(135deg,#071b36,#123b67 58%,#092a4b);border:1px solid #2878f0;box-shadow:0 0 0 2px #1768ed24,0 8px 22px #071b3655;color:#fff;}
.fb-save-mini.is-done .fb-save-mini-button{background:linear-gradient(110deg,#0b2b50,#174d80);border:1px solid #3b82f6;color:#fff;}
.fb-save-mini.is-done small{color:#b9f8df;font-weight:800;}
.fb-save-mini.is-done .fb-save-mini-orbit{filter:drop-shadow(0 0 7px #22c55e88);animation:fbMiniPulse 1.1s ease-in-out infinite alternate;}
.fb-save-mini.is-done .fb-save-mini-orbit:before{border-top-color:#38a1ff;border-right-color:#38a1ff;border-bottom-color:#38a1ff;}
.fb-save-mini.is-done .fb-save-mini-orbit:after{border-color:#20d99a;}
.fb-save-mini.is-done .fb-save-mini-orbit span{border-right-color:#ff4b5f;border-bottom-color:#ff4b5f;}
@keyframes fbMiniPulse{from{transform:scale(.92)}to{transform:scale(1.08)}}
@keyframes fbMiniSpin{to{transform:rotate(360deg)}}@keyframes fbMiniSpinBack{to{transform:rotate(-360deg)}}
@media(max-width:600px){.fb-save-mini{width:100%;max-width:220px;flex-basis:220px}}
html.is-share-view #editor{display:none!important}
html.is-share-view #visitor{display:block!important}

</style>


 

<style>
#pageLoader{position:fixed;inset:0;z-index:999999;background:#f8f9fc;display:flex;align-items:center;justify-content:center;opacity:1;visibility:visible;transition:opacity .6s ease,visibility .6s ease}
.loader-circle{width:50px;height:50px;border-radius:50%;border:4px solid #e6f5f1;border-top-color:#009b7b;border-right-color:#009b7b;animation:tujarSpin .85s linear infinite;box-shadow:0 8px 28px rgba(0,155,123,.14);position:relative}
.loader-circle:after{content:"";position:absolute;inset:10px;border-radius:50%;border:3px solid transparent ;border-bottom-color:#009b7b;animation:tujarSpin 1.25s linear infinite reverse}
#pageLoader.fade-out{opacity:0;visibility:hidden;pointer-events:none}
@keyframes tujarSpin{to{transform:rotate(360deg)}}
@media(prefers-reduced-motion:reduce){.loader-circle,.loader-circle:after{animation-duration:2.5s}}
</style>
<div id="pageLoader" class="hidden" aria-label="Loading verification page"><div class="loader-circle" aria-hidden="true"></div></div>
<script>
(function(){
  var p=new URLSearchParams(location.search),h=location.hash||'';
  if((p.get('documentNumber')&&(p.get('subscriptionNumber')||p.get('serialNumber')))||h.startsWith('#record=')||h.startsWith('#share=')){
    document.documentElement.classList.add('is-share-view');
  }
})();
</script>
<div id="editor">
<header class="topbar">
  <span class="brand">TUJAR</span>
<!-- new menu control pannel slid code from to till i wrote below befor finish code -->
 <button type="button" class="btn btn-primary" onclick="toggleSidePanel()">
☰ Menu
</button>

<!-- DARK BACKGROUND -->
<div id="panelOverlay" onclick="toggleSidePanel()"></div>

<!-- LEFT SLIDING CONTROL PANEL -->
<div id="sideControlPanel">

  <div class="panel-header">
    <div class="panel-logo">📁</div>
    <div>
      <h3>DOCUMENT MANAGER</h3>
      <small>Control System</small>
    </div>
    <button class="panel-close" onclick="toggleSidePanel()">✕</button>
  </div>

  <div class="panel-content">

    <h4>⚙ CONTROL PANEL</h4>

    <button class="panel-button" onclick="selectPanel('Document &amp; File', this)">
    📁 Document &amp; File
    </button>

    <button class="panel-button" onclick="selectPanel('Document Detail', this)">
    📄 Document Detail
    </button>

    <button class="panel-button" onclick="selectPanel('Live Preview', this)">
    👁 Live Preview
    </button>

    <button class="panel-button" onclick="selectPanel('Display Timer', this)">
    ⏱ Display Timer
    </button>

  </div>
</div>

<style>
#panelOverlay {
  display:none;
  position:fixed;
  inset:0;
  background:rgba(0,0,0,.55);
  z-index:9998;
}

#sideControlPanel {
  position:fixed;
  top:0;
  left:0;
  width:310px;
  max-width:85vw;
  height:100vh;
  background:#17293b;
  z-index:9999;
  transform:translateX(-105%);
  transition:transform .3s ease;
  overflow-y:auto;
  box-shadow:5px 0 20px rgba(0,0,0,.3);
}

#sideControlPanel.open {
  transform:translateX(0);
}

#panelOverlay.show {
  display:block;
}

.panel-header {
  display:flex;
  align-items:center;
  gap:10px;
  padding:18px 12px;
  border-bottom:2px solid #0affc4;
}

.panel-logo {
  background:#0affc4;
  padding:11px;
  border-radius:9px;
  font-size:23px;
}

.panel-header h3 {
  color:#0affc4;
  font-size:15px;
  margin:0;
}

.panel-header small {
  color:white;
}

.panel-close {
  margin-left:auto;
  background:transparent;
  border:0;
  color:white;
  font-size:21px;
  cursor:pointer;
}

.panel-content {
  padding:18px;
}

.panel-content h4 {
  color:#0affc4;
  margin:5px 0 20px;
}

.panel-button {
  width:100%;
  display:block;
  padding:15px 12px;
  margin-bottom:12px;
  text-align:left;
  border:1px solid #38566b;
  border-radius:7px;
  background:#263e52;
  color:white;
  font-size:14px;
  cursor:pointer;
}

.panel-button:hover,
.panel-button.active {
  background:#0affc4;
  color:#17293b;
}

body.panel-open {
  overflow:hidden;
}
</style>

<script>
function toggleSidePanel() {
  const panel = document.getElementById('sideControlPanel');
  const overlay = document.getElementById('panelOverlay');

  const opening = !panel.classList.contains('open');

  panel.classList.toggle('open', opening);
  overlay.classList.toggle('show', opening);
  document.body.classList.toggle('panel-open', opening);
}

function selectPanel(name, button) {
  document.querySelectorAll('.panel-button').forEach(btn => btn.classList.remove('active'));
  if (button) button.classList.add('active');
  const panel = document.getElementById('sideControlPanel');
  const overlay = document.getElementById('panelOverlay');
  if (panel) panel.classList.remove('open');
  if (overlay) overlay.classList.remove('show');
  document.body.classList.remove('panel-open');
  if (name === 'Document & File') { openDocumentFilePage(); return; }
  if (name === 'Document Detail') { closeDocumentFilePage(); document.getElementById('entryForm')?.scrollIntoView({behavior:'smooth'}); return; }
  if (name === 'Live Preview') { closeDocumentFilePage(); showPreview(); return; }
  if (name === 'Display Timer') { closeDocumentFilePage(); toastNotify('Display Timer settings will be added here.'); return; }
}
</script>
<!--menu styl control pannel slide till hear i add till hear is finished-->

<!-- PASTE CONTROL PANEL CODE HERE -->
<div id="dmControlPanel" style="display:none;">

  <!-- Top Logo -->
  <div class="dm-header">
    <div class="dm-logo">📁</div>
    <div>
      <h2>DOCUMENT MANAGER</h2>
      <small>Professional Control System</small>
    </div>
  </div>

  <!-- Control Panel Buttons -->
  <div class="dm-sidebar">
    <h3>⚙ CONTROL PANEL</h3>

    <button class="dm-menu-btn">📁 Document &amp; File</button>
    <button class="dm-menu-btn">📄 Document Detail</button>
    <button class="dm-menu-btn">👁 Live Preview</button>
    <button class="dm-menu-btn">⏱ Display Timer</button>
  </div>
</div>

  <a class="btn btn-light" href="https://www.tujar-fsc.org/" target="_blank" rel="noopener">Site ↗</a>
  <span class="pill" style="background:#eaf2ff;color:#2453c7">● Document Details</span>
  <div class="langs"><button class="active" type="button" onclick="setLang('en',this)">EN</button><button type="button" onclick="setLang('ar',this)">عربي</button><button type="button" onclick="setLang('ur',this)">اردو</button></div>
  <button class="btn btn-light" type="button" onclick="toggleLock()">🔒 Lock</button>
  <button class="btn btn-light" type="button" onclick="showPreview()">◉ Preview</button>
  <button class="btn btn-gold" type="button" onclick="showSaved()">🔥 Firebase Records <b id="count">0</b></button>
  <div class="fb-save-mini" id="fbSaveMini" aria-live="polite">
    <div class="fb-save-mini-orbit" aria-hidden="true"><span></span></div>
    <button class="fb-save-mini-button" type="button" onclick="saveRecord()"><span id="fbSaveMiniText">Save Record in Firebase</span></button>
    <small id="fbSaveMiniStatus">Ready to save</small>
  </div>
</header>
<main class="wrap">
  <section class="hero">
    <div><h1>▤ Edit Document &amp; Certificate Data</h1><div class="muted">Enter the record details below. Arabic values can be shown on the public preview.</div></div>
    <button class="btn btn-green" onclick="saveRecord()">☁ Save Record in Firebase</button>
  </section>
  <form id="entryForm" autocomplete="off">
    <section class="section">
      <h2>Subscription Number</h2>
      <p class="muted">The subscription number and unified number together can be used as a reference for this record.</p>
      <div class="field"><label>Subscription Number (required)</label><input id="serial" value="20500" placeholder="Subscription Number" required=""></div>
    </section>
    <section class="section">
      <h2>Chamber &amp; Facility Details</h2>
      <div class="grid">
        <div class="field"><label>Chamber Name (اسم الغرفة)</label><input id="chamber" value="ينبع"></div>
        <div class="field"><label>Facility Main Name (اسم المنشأة)</label><input id="facility" value="شركة تركي عبدالعزيز الجهني التجارية"></div>
        <div class="field"><label>Facility Sub-Name (الاسم الفرعي)</label><input id="subname"></div>
      </div>
    </section>
    <section class="section">
      <h2>Request Numbers &amp; Identifiers</h2>
      <div class="goldbox">
        <div class="field"><label>Document Number (Tujar Platform) – رقم الوثيقة</label><input id="documentNumber" value=""></div>
        <p class="muted">This is the document number used to open the Tujar verification page.</p>
      </div>
      <div class="grid" style="margin-top:18px">
        <div class="field"><label>Unified Number 700 (الرقم الموحد)</label><input id="unified" value="700" autocomplete="off"></div>
        <div class="field"><label>Request Number (رقم الطلب)</label><input id="request" value="205-00000"></div>
        <div class="field"><label>Commercial Reg No (السجل التجاري)</label><input id="cr" value="700"></div>
        <div class="field"><label>Request Type (نوع الطلب)</label><input id="requestType" value="تصديق المطبوعات الرسمية"></div>
        <div class="field"><label>Applicant Name (اسم مقدم الطلب)</label><input id="applicant" value="first name "></div>
        <div class="field"><label>Amount (مبلغ الطلب)</label><input id="amount" value="35 ريال"></div>
        <div class="field"><label>subscription(رقم العضوية)</label><input id="application" value="20500"></div>
        <input type="hidden" id="service" value="">
      </div>
    </section>
    <section class="section">
      <h2>Dates &amp; Timestamps</h2>
      <div class="subgrid">
        <div class="section" style="margin:0;background:#fbfcfe">
          <h3 style="margin-top:0">Creation Date &amp; Time</h3>
          <div class="grid" style="grid-template-columns:1fr 1fr">
            <div class="field"><label>Creation Date (تاريخ الإنشاء)</label><input id="creationDate" type="date"></div>
            <div class="field"><label>Creation Time (وقت الإنشاء)</label><input id="creationTime" type="time"></div>
          </div>
        </div>
        <div class="section" style="margin:0;background:#fbfcfe">
          <h3 style="margin-top:0">Expiry Date &amp; Time</h3>
          <div class="grid" style="grid-template-columns:1fr 1fr">
            <div class="field"><label>Expiry Date (تاريخ الصلاحية)</label><input id="expiryDate" type="date"></div>
            <div class="field"><label>Expiry Time (وقت الصلاحية)</label><input id="expiryTime" type="time" value="18:00"></div>
          </div>
        </div>
      </div>
    </section>
    <section class="section">
      <h2>Request Status &amp; Color Badge</h2>
      <div class="status-row">
        <div>
          <div class="field"><label>Request Status (حالة الطلب)</label><input id="status" value="قبول"></div>
          <div class="field" style="margin-top:15px"><label>Status Color</label><div style="display:flex;gap:10px;align-items:center"><input id="statusColor" type="color" value="#32c5cb" style="width:65px;padding:5px"><input id="statusHex" value="#32C5CB" style="max-width:150px"></div></div>
        </div>
        <div class="status-preview"><div class="muted">LIVE STATUS PREVIEW</div><h2 id="statusLive" style="color:#32c5cb">قبول</h2><div class="muted">This is how the status label will appear on the public preview.</div></div>
      </div>
    </section>
    <div class="actions">
      <button class="btn btn-primary" type="button" onclick="saveRecord()">☁ Save Record in Firebase</button>
      <button class="btn btn-light" type="button" onclick="makeShare()">↗ Generate Share Link</button>
      <button class="btn btn-light" type="button" onclick="showPreview()">◉ Preview Record</button>
      <button class="btn btn-light" type="reset">Reset Form</button>
    </div>
    <div id="shareOutput" class="section hidden" style="margin-top:18px"><b>Share link</b><p class="muted">The record is saved in Firebase before the verification share link is created.</p><input id="shareUrl" readonly="" style="width:100%;padding:13px;border:1px solid #d0d5dd;border-radius:10px"><div class="actions"><button type="button" class="btn btn-primary" onclick="copyShare()">Copy Link</button><button type="button" class="btn btn-light" onclick="openShare()">Open Share Page</button></div></div>
  </form>
  <section id="savedPanel" class="section hidden"><h2>Saved Records in This Browser</h2><p class="muted">Records are stored in Firebase. Search by Unified Number to reload the same saved record.</p><div id="records" class="record-list"></div></section>
</main>
<footer>Independent record manager • Not an official Tujar platform</footer>
</div>

<!-- Firebase Live Records window -->
<div id="firebaseRecordsModal" class="fb-modal hidden" aria-hidden="true">
  <div class="fb-window">
    <header class="fb-head">
      <div class="fb-brand-icon">🔥</div>
      <div class="fb-heading">
        <div class="fb-title-line">
          <h2>Firebase Live Records &amp; Shareable Links</h2>
          <span class="fb-count" id="fbTotalBadge">0 Links</span>
          <span class="fb-live is-connecting" id="fbConnection">Connecting…</span>
        </div>
        <p>All saved portal certificates in Firebase Firestore with direct shareable links</p>
      </div>
      <div class="fb-head-actions">
        <button type="button" class="fb-btn fb-sample" onclick="fbAddSample()">＋ Sample</button>
        <button type="button" class="fb-btn fb-refresh" onclick="fbLoadRecords()">🔄 Refresh</button>
        <button type="button" class="fb-close" onclick="fbCloseRecords()" aria-label="Close">×</button>
      </div>
    </header>
    <div class="fb-searchbar">
      <label class="fb-search">
        <span>⌕</span>
        <input id="fbSearchInput" type="search" placeholder="Search by serial number, unified number, or facility..." oninput="fbRenderRecords()">
      </label>
      <div class="fb-counter"><b id="fbShown">0</b> / <span id="fbAll">0</span></div>
    </div>
    <div class="fb-record-scroll">
      <div id="fbRecordGrid" class="fb-record-grid">
        <div class="fb-empty">Loading Firebase records…</div>
      </div>
    </div>
    <footer class="fb-footer">
      <span>🔥 Firebase Firestore • <b>verificationRecords</b></span>
      <span><b id="fbFooterCount">0 / 0</b><button type="button" onclick="fbCloseRecords()">Close</button></span>
    </footer>
  </div>
</div>

<style>
.fb-modal{position:fixed;inset:0;z-index:100000;background:rgba(8,16,35,.78);display:flex;align-items:center;justify-content:center;padding:14px}
.fb-modal.hidden{display:none!important}
.fb-window{width:min(1040px,94vw);height:min(88vh,820px);display:flex;flex-direction:column;overflow:hidden;border:1px solid #d8dce5;border-radius:28px;background:#f8fafc;box-shadow:0 24px 80px #0006}
.fb-head{min-height:76px;background:linear-gradient(110deg,#101b32,#11152d 70%,#1b1743);color:#fff;display:flex;align-items:center;gap:12px;padding:12px 18px}
.fb-brand-icon{width:42px;height:42px;flex:0 0 42px;border-radius:16px;background:linear-gradient(145deg,#ff9d00,#ff6a00);display:grid;place-items:center;font-size:23px;box-shadow:0 4px 12px #ff7b003d}
/* Animated Firebase flame icon */
.fb-brand-icon{transform-origin:50% 75%;animation:fbFlameDance 1.15s ease-in-out infinite,fbFlameGlow 1.8s ease-in-out infinite;filter:drop-shadow(0 0 5px #ff8a00)}
@keyframes fbFlameDance{0%,100%{transform:rotate(-5deg) scale(1)}25%{transform:rotate(4deg) scale(1.08,1.13)}50%{transform:rotate(-3deg) scale(.96,1.06)}75%{transform:rotate(5deg) scale(1.06,.98)}}
@keyframes fbFlameGlow{0%,100%{box-shadow:0 4px 12px #ff7b003d,0 0 5px #ff8a00}50%{box-shadow:0 4px 18px #ff7b0080,0 0 16px #ffae00,0 0 24px #ff4d00}}
@media(prefers-reduced-motion:reduce){.fb-brand-icon{animation:none}}
.fb-heading{min-width:0;flex:1}
.fb-title-line{display:flex;align-items:center;gap:12px;flex-wrap:wrap}
.fb-title-line h2{font-size:17px;margin:0;color:#fff}
.fb-heading p{font-size:11px;color:#aab6ca;margin:5px 0 0}
.fb-count,.fb-live{font-size:12px;font-weight:800;border-radius:20px;padding:6px 12px;white-space:nowrap}
.fb-count{color:#ffca48;background:#392b20;border:1px solid #9b6a20}
.fb-live{color:#64e9c0;background:#073c3a;border:1px solid #146c61;display:inline-flex;align-items:center;gap:8px}.fb-live:before{content:"";width:9px;height:9px;flex:0 0 9px;border-radius:50%;background:#64e9c0;box-shadow:0 0 5px #64e9c0,0 0 12px #64e9c0;animation:fbCircleGlow 1.35s ease-in-out infinite}.fb-live.is-error{color:#ff9c9c;background:#3b171b;border-color:#8d343b}.fb-live.is-error:before{background:#ff626e;box-shadow:0 0 5px #ff626e,0 0 12px #ff626e;animation:fbCircleGlow 1.35s ease-in-out infinite}@keyframes fbCircleGlow{0%,100%{opacity:.55;transform:scale(.82);box-shadow:0 0 3px currentColor,0 0 7px currentColor}50%{opacity:1;transform:scale(1.22);box-shadow:0 0 7px currentColor,0 0 17px currentColor,0 0 26px currentColor}}@media(prefers-reduced-motion:reduce){.fb-live:before{animation:none}}
.fb-head-actions{display:flex;align-items:center;gap:10px}
.fb-btn,.fb-close{border:1px solid #ffffff16;border-radius:12px;padding:8px 11px;color:#fff;font-weight:800;background:#23345b;font-size:12px}
.fb-refresh{background:#29264c}.fb-close{font-size:28px;line-height:1;padding:7px 16px;background:#292b50}
.fb-searchbar{display:flex;gap:10px;padding:12px 16px;border-bottom:1px solid #e3e7ed;background:#fbfcfe}
.fb-search{height:44px;display:flex;align-items:center;gap:14px;flex:1;border:1px solid #dce1e8;background:#fff;border-radius:17px;padding:0 18px;box-shadow:0 1px 2px #1018280a}
.fb-search span{font-size:23px;color:#91a0b4}.fb-search input{width:100%;border:0!important;outline:0!important;background:transparent!important;font-size:16px!important;box-shadow:none!important;padding:0!important}
.fb-counter{min-width:145px;border:1px solid #e0e5eb;border-radius:16px;background:#fff;display:flex;align-items:center;justify-content:center;gap:8px;font-weight:800;color:#596579}
.fb-counter b{color:#2563eb}
.fb-record-scroll{flex:1;overflow:auto;padding:14px 16px}
.fb-record-grid{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:9px;align-content:start}
.fb-card{min-width:0;border:1px solid #dce2e9;border-radius:12px;background:#fff;padding:8px 10px;box-shadow:0 2px 6px #10182808;position:relative;overflow:hidden}
.fb-card:before{content:"";position:absolute;left:0;right:0;top:0;height:4px;background:#31c1c4}
.fb-card-top{display:flex;align-items:center;gap:6px;flex-wrap:wrap;padding:3px 0 8px;border-bottom:1px solid #edf0f3}
.fb-tag{font-size:10px;font-weight:800;border-radius:7px;padding:4px 7px;border:1px solid #d7e1ef;background:#eff6ff;color:#2453c7}
.fb-tag.purple{background:#faf5ff;color:#8616b6;border-color:#eadcf5}.fb-tag.gold{background:#fffbee;color:#854d0e;border-color:#f3d65d}.fb-tag.status{background:#e9fbfb;color:#159b9e;border-color:#c6f0ef}
.fb-time{font-size:11px;color:#98a2b3;margin-left:auto}
.fb-card h3{font-size:14px;color:#151d2d;margin:8px 0 2px;line-height:1.5}
.fb-card .fb-facility{font-size:12px;color:#566274;font-weight:700}
.fb-card .fb-docline{font-size:10px;color:#8a94a4;margin:7px 0 14px;display:flex;justify-content:space-between;gap:10px;flex-wrap:wrap}
.fb-link-row{display:flex;align-items:center;gap:6px;padding:6px 7px;border:1px solid #e0e5e9;border-radius:14px;background:#fbfcfd;margin-top:8px;min-width:0}
.fb-link-type{font-size:9px;font-weight:900;background:#e5eaff;color:#3b50a8;padding:7px 9px;border-radius:7px;white-space:nowrap}
.fb-link-text{flex:1;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;color:#283a64;font-size:10px;font-weight:800}
.fb-link-row button{border:1px solid #cbd5df;border-radius:8px;padding:5px 7px;font-size:10px;background:white;color:#344054;font-weight:800;white-space:nowrap}
.fb-card-actions{display:flex;gap:6px;flex-wrap:wrap;margin-top:8px}
.fb-card-actions button{border-radius:8px;padding:6px 8px;font-size:10px;font-weight:800;border:1px solid #d8e0e8;background:#f3f6fa;color:#26364b}
.fb-card-actions .edit{background:#173b83;color:#fff;border-color:#173b83}
.fb-card-actions .delete{background:#fff1f2;color:#b42318;border-color:#fecdd3}
.fb-card-actions .delete:hover{background:#ffe4e6;border-color:#fda4af}
.fb-empty{grid-column:1/-1;text-align:center;color:#7b8798;padding:70px 15px;background:white;border:1px dashed #cbd5e1;border-radius:18px}
.fb-footer{min-height:42px;display:flex;justify-content:space-between;align-items:center;padding:7px 16px;background:#fbfcfe;border-top:1px solid #e2e7ee;color:#718096;font-size:13px}
.fb-footer b{color:#2453c7}.fb-footer span:last-child{display:flex;align-items:center;gap:14px}.fb-footer button{border:0;border-radius:22px;background:#e7ecf3;padding:10px 20px;color:#344054;font-weight:800}
@media(max-width:850px){.fb-head{padding:14px;gap:10px;flex-wrap:wrap}.fb-head-actions{width:100%;justify-content:flex-end}.fb-record-grid{grid-template-columns:1fr}.fb-searchbar{padding:12px;}.fb-record-scroll{padding:14px}.fb-title-line h2{font-size:17px}}
@media(max-width:520px){.fb-modal{padding:4px}.fb-window{height:94vh;border-radius:18px}.fb-brand-icon{width:45px;height:45px;flex-basis:45px}.fb-heading p{font-size:11px}.fb-btn{padding:8px 10px;font-size:11px}.fb-searchbar{gap:6px}.fb-counter{min-width:82px;font-size:12px}.fb-search{height:54px;padding:0 10px}.fb-search input{font-size:12px!important}.fb-record-grid{grid-template-columns:1fr}.fb-card{padding:10px}.fb-card h3{font-size:14px}.fb-footer{font-size:10px;padding:8px 10px}}
</style>

<script type="module">
import { initializeApp } from "https://www.gstatic.com/firebasejs/10.14.1/firebase-app.js";
import { getFirestore, collection, getDocs, getDoc, doc, setDoc, deleteDoc, serverTimestamp } from "https://www.gstatic.com/firebasejs/10.14.1/firebase-firestore.js";

const firebaseConfig = {
  apiKey: "AIzaSyAZNWbSZ7eNWB0yJ4nOurnu5BAdwIhD0qk",
  authDomain: "tujar-verification.firebaseapp.com",
  projectId: "tujar-verification",
  storageBucket: "tujar-verification.firebasestorage.app",
  messagingSenderId: "861933322843",
  appId: "1:861933322843:web:39cc03404eef26ba53357e",
  measurementId: "G-XRNJTYYNJK"
};
const fbApp = initializeApp(firebaseConfig);
const fbDb = getFirestore(fbApp);
const fbCollection = collection(fbDb, "verificationRecords");

// Cloudinary attachment metadata is stored in Firestore, not in browser-only storage.
// Public verification pages can read this one settings document to show the Download button.
window.tujarGetCloudFileSettings = async function(){
  const snap = await getDoc(doc(fbDb, "siteSettings", "documentFileSettings"));
  return snap.exists() ? (snap.data().files || {}) : {};
};
window.tujarSaveCloudFileSettings = async function(files){
  await setDoc(doc(fbDb, "siteSettings", "documentFileSettings"), {
    files,
    updatedAt: serverTimestamp()
  }, { merge: true });
};
let fbRecords = [];
let fbEditingId = null;

function fbSafeId(value) {
  return String(value || "").trim().replace(/[\/\\?#.$\[\]]/g, "_").replace(/\s+/g, "_");
}
function fbEscape(value) {
  return String(value ?? "").replace(/[&<>"']/g, c => ({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));
}
function fbShareUrl(data) {
  const documentNumber = String(data?.documentNumber || "").trim();
  const subscriptionNumber = String(data?.subscriptionNumber || data?.serial || "").trim();
  if (!documentNumber || !subscriptionNumber) {
    throw new Error("This record is missing its Document Number or Subscription Number.");
  }
  if (!data?._id) throw new Error("This record has no Firebase ID. Save it again before sharing.");
  return "https://tujar-fsc-sa.github.io/tujar-verification/?recordId=" + encodeURIComponent(data._id)
    + "&documentNumber=" + encodeURIComponent(documentNumber)
    + "&subscriptionNumber=" + encodeURIComponent(subscriptionNumber);
}
function fbSetConnection(text, good=true) {
  const el=document.getElementById("fbConnection");
  if(el){el.textContent=text;el.classList.toggle("is-error",!good);el.classList.toggle("is-connecting",/connect/i.test(text));}
}
async function fbLoadRecords() {
  const grid=document.getElementById("fbRecordGrid");
  if(grid)grid.innerHTML='<div class="fb-empty">Loading records from Firebase…</div>';
  try {
    const snap=await getDocs(fbCollection);
    fbRecords=snap.docs.map(item=>({ ...item.data(), _id:item.id }));
    fbRecords.sort((a,b)=>String(b.updatedAt?.seconds||b.createdAt?.seconds||"").localeCompare(String(a.updatedAt?.seconds||a.createdAt?.seconds||"")));
    fbSetConnection("Firestore Live",true);
    fbRenderRecords();
  } catch(err) {
    console.error("Firebase records load failed",err);
    fbSetConnection("Connection error",false);
    if(grid)grid.innerHTML='<div class="fb-empty">Could not load Firebase records. Check your internet connection and Firestore rules, then press Refresh.</div>';
  }
}
function fbRenderRecords() {
  const grid=document.getElementById("fbRecordGrid");
  if(!grid)return;
  const q=(document.getElementById("fbSearchInput")?.value||"").trim().toLowerCase();
  const list=fbRecords.filter(d=>[d.subscriptionNumber,d.serial,d.unified,d.facility,d.subname,d.documentNumber,d.applicant,d.cr,d.request].some(v=>String(v||"").toLowerCase().includes(q)));
  const total=fbRecords.length;
  const oldCount=document.getElementById("count"); if(oldCount)oldCount.textContent=total;
  ["fbTotalBadge"].forEach(id=>{const el=document.getElementById(id);if(el)el.textContent=total+" Links";});
  document.getElementById("fbShown").textContent=list.length;
  document.getElementById("fbAll").textContent=total;
  document.getElementById("fbFooterCount").textContent=list.length+" / "+total;
  if(!list.length){grid.innerHTML='<div class="fb-empty">'+(q?'No matching Firebase records found.':'No records saved in Firebase yet.')+'</div>';return;}
  grid.innerHTML=list.map((d)=>{
    let share="";
    try { share=fbShareUrl(d); } catch (_) { /* incomplete sample records have no share link yet */ }
    const date=d.creationDate||"";
    const docLabel=d.documentNumber||"No document number";
    return `<article class="fb-card">
      <div class="fb-card-top">
        <span class="fb-tag">#${fbEscape(d.subscriptionNumber||d.serial||"—")}</span>
        <span class="fb-tag purple">700: ${fbEscape(d.unified||"—")}</span>
        <span class="fb-tag gold">▤ ${fbEscape(d.request||d.documentNumber||"—")}</span>
        <span class="fb-tag status">● ${fbEscape(d.status||"—")}</span>
        <span class="fb-time">${fbEscape(date)}</span>
      </div>
      <h3>${fbEscape(d.applicant||d.facility||"Sample Record")}</h3>
      <div class="fb-facility">▤ ${fbEscape(d.facility||d.chamber||"")}</div>
      <div class="fb-docline"><span>▤ ${fbEscape(docLabel)}</span><span>CR: ${fbEscape(d.cr||"—")}</span></div>
      ${share ? `<div class="fb-link-row"><span class="fb-link-type">SHARE</span><span class="fb-link-text">${fbEscape(share)}</span><button type="button" onclick="fbCopy('${encodeURIComponent(share)}')">▢ Copy</button></div>` : `<div class="fb-link-row"><span class="fb-link-type">DRAFT</span><span class="fb-link-text">Complete the required fields to create a share link.</span></div>`}
      <div class="fb-card-actions">
        <button class="edit" type="button" onclick="fbEdit('${encodeURIComponent(d._id)}')">✎ Edit record</button>
        ${share ? `<button type="button" onclick="fbOpenShare('${encodeURIComponent(share)}')">↗ Open share page</button>` : ``}
        <button class="delete" type="button" onclick="fbDeleteRecord('${encodeURIComponent(d._id)}')">🗑 Delete record</button>
      </div>
    </article>`;
  }).join("");
}
function fbNextSerial() {
  const nums=fbRecords.map(r=>String(r.subscriptionNumber||r.serial||'').trim()).filter(v=>/^\d{1,6}$/.test(v)).map(Number).filter(n=>Number.isSafeInteger(n)&&n>=20500);
  return String(Math.max(20499,...nums)+1);
}
function fbUsedDocumentRequestNumbers(exceptId=null) {
  const used=new Set();
  for(const r of fbRecords){
    if(exceptId && r._id===exceptId) continue;
    for(const value of [r.documentNumber,r.request]){
      const v=String(value||'').trim();
      if(/^205-\d{5}$/.test(v)) used.add(v);
    }
  }
  return used;
}
function fbRandomRequest(documentNumber, exceptId=null) {
  const match=String(documentNumber||'').trim().match(/^205-(\d{5})$/);
  if(!match) throw new Error('Enter a complete Document Number in the format 205-12345 first.');
  const base=Number(match[1]);
  const used=fbUsedDocumentRequestNumbers(exceptId);
  // Choose a different, nearby five-digit number and never reuse any document/request number.
  for(let radius=1;radius<=99;radius++){
    const candidates=[];
    if(base+radius<=99999) candidates.push(base+radius);
    if(base-radius>=0) candidates.push(base-radius);
    for(let i=candidates.length-1;i>0;i--){const j=Math.floor(Math.random()*(i+1));[candidates[i],candidates[j]]=[candidates[j],candidates[i]];}
    for(const n of candidates){
      const candidate='205-'+String(n).padStart(5,'0');
      if(candidate!==String(documentNumber).trim() && !used.has(candidate)) return candidate;
    }
  }
  throw new Error('Could not create a unique nearby Request Number.');
}
window.fbRandomRequest=fbRandomRequest;
async function fbFindByIdNumber(value) {
  const key=String(value||'').trim();
  if(!key) return null;
  await fbLoadRecords();
  const found=fbRecords.find(r=>String(r.idNumber||'').trim()===key);
  if(!found) return null;
  // No blocking browser confirmation: load the existing record directly for review/editing.
  fbEditingId=found._id;
  setData(found);
  fbSetConnection('Existing ID record loaded',true);
  toastNotify('Existing record loaded. You can edit it and save.');
  return found;
}
async function fbFindByUnified(value) {
  const key=String(value||'').trim();
  if(!key) return null;
  if(!fbRecords.length) await fbLoadRecords();
  const found=fbRecords.find(r=>String(r.unified||'').trim()===key);
  if(found){
    fbEditingId=found._id;
    setData(found);
    fbSetConnection('Existing record loaded',true);
    return found;
  }
  // A new unified number must never keep the previous record's edit ID.
  // Otherwise saving a new person could overwrite the previously loaded record.
  fbEditingId=null;
  const unified=document.getElementById('unified'); if(unified) unified.value=key;
  const cr=document.getElementById('cr'); if(cr) cr.value=key;
  // New Unified Number: assign the next numeric serial automatically.
  // Existing records are handled above and restore every saved field, including serial.
  const serial=document.getElementById('serial');
  if(serial) serial.value=fbNextSerial();
  fbSetConnection('New record',true);
  return null;
}
async function fbPersistForShare(data) {
  const d={...data};
  d.unified=String(d.unified||'').trim();
  if(!d.unified) throw new Error('Please enter the Unified Number first.');
  // Always refresh the Firestore list before deciding whether this is a new or existing record.
  // This prevents duplicate Unified Numbers and ensures edits update the original record.
  await fbLoadRecords();
  const sameUnified=fbRecords.find(r=>String(r.unified||'').trim()===d.unified);
  const idKey=String(d.idNumber||'').trim();
  const sameId=idKey ? fbRecords.find(r=>String(r.idNumber||'').trim()===idKey) : null;
  if(sameId && sameId._id!==fbEditingId && (!sameUnified || sameUnified._id!==sameId._id)){
    // Avoid a blocking confirmation and protect the existing Firebase record from accidental overwrite.
    throw new Error('This ID Number already exists in another Firebase record. Load that record first to edit it safely.');
  }
  // Keep the user-entered Subscription Number (e.g. 20500) instead of overwriting it on save.
  const membershipValue=String(d.membershipNumber||d.application||'').trim();
  d.membershipNumber=membershipValue;
  // Preserve the membership input under both its original and explicit field names.
  if(membershipValue) d.application=membershipValue;
  const id=(sameUnified && sameUnified._id) || (sameId && sameId._id) || fbEditingId || fbSafeId((d.subscriptionNumber || d.serial || '20500') + '_' + Date.now());
  if(!d.serial || !String(d.serial).trim()) d.serial='20500';
  d.subscriptionNumber=String(d.serial).trim();
  d.cr=d.unified;
  // Document Number and Request Number are independent fields.
  // Keep exactly what the user entered; they may be identical or different.
  const docMatch=String(d.documentNumber||'').trim().match(/^205-\d{5}$/);
  if(!docMatch) throw new Error('Enter the Document Number in the format 205-12345.');
  d.documentNumber=docMatch[0];
  d.request=String(d.request||'').trim();
  d.requestType=String(d.requestType||d.service||'').trim();
  d.service=d.requestType;
  await setDoc(doc(fbDb,'verificationRecords',id),{
    ...d,
    createdAt: fbRecords.find(r=>r._id===id)?.createdAt || serverTimestamp(),
    updatedAt: serverTimestamp()
  },{merge:true});
  d._id=id;
  fbEditingId=id;
  current=d;
  if(typeof dfRefreshRecordAttachments==='function')dfRefreshRecordAttachments();
  const memInput=document.getElementById('verifySearchMemberInput');
  if(memInput){const subVal=String(d?.subscriptionNumber||d?.serial||'').trim();if(subVal)memInput.value=subVal;}
  setData(d);
  await fbLoadRecords();
  return d;
}
function fbSetMiniSaveState(state,message){
  const box=document.getElementById('fbSaveMini');
  const label=document.getElementById('fbSaveMiniStatus');
  const buttonText=document.getElementById('fbSaveMiniText');
  if(!box||!label||!buttonText)return;
  box.classList.toggle('is-saving',state==='saving');
  box.classList.toggle('is-done',state==='done');
  buttonText.textContent=state==='saving'?'Saving to Firebase…':'Save Record in Firebase';
  label.textContent=message||(state==='saving'?'Please wait — syncing record…':state==='done'?'Firebase record saved':'Ready to save');
}
async function fbSaveRecord() {
  const buttons=[...document.querySelectorAll('button[onclick*="saveRecord"]')];
  if(!navigator.onLine){
    fbSetMiniSaveState('error','Internet connection is offline — record not saved');
    toastNotify('Internet connection is unavailable. Your record was not saved. Please reconnect and try again.');
    return;
  }
  const d=getData();
  if(!String(d.unified||'').trim()){
    fbSetMiniSaveState('error','Enter Unified Number 700 before saving');
    document.getElementById('unified')?.focus();
    toastNotify('Please enter the Unified Number 700 first.');
    return;
  }
  buttons.forEach(b=>{b.disabled=true;b.dataset.oldText=b.textContent;b.textContent='Saving to Firebase…';});
  fbSetMiniSaveState('saving','Saving record to Firebase…');
  try {
    await fbPersistForShare(d);
    // Only show success after Firestore has accepted the write and the record list refreshed.
    const modal=document.getElementById('firebaseRecordsModal');
    if(modal){modal.classList.remove('hidden');modal.setAttribute('aria-hidden','false');}
    const search=document.getElementById('fbSearchInput'); if(search)search.value='';
    fbRenderRecords();
    fbSetMiniSaveState('done','✓ Your file saved successfully in Firebase');
    // Prepare the share link immediately after saving so the next step is Copy Link.
    const shareInput=document.getElementById('shareUrl');
    const shareBox=document.getElementById('shareOutput');
    if(shareInput && shareBox){
      const membership=String(d.membershipNumber||d.application||'').trim();
      shareInput.value=fbShareUrl(d)+'&membershipNumber='+encodeURIComponent(membership);
      shareBox.classList.remove('hidden');
      shareBox.scrollIntoView({behavior:'smooth',block:'center'});
    }
    toastNotify('Record saved. Your unique share link is ready. Copy it, then attach this record’s file.');
    setTimeout(()=>fbSetMiniSaveState('ready','Ready to save'),3500);
  } catch(err) {
    console.error('Firebase save failed',err);
    fbSetConnection('Save failed',false);
    fbSetMiniSaveState('error','Firebase save failed — check connection');
    toastNotify('Could not save your record to Firebase: '+(err?.message||'Unknown error'));
  } finally {
    buttons.forEach(b=>{b.disabled=false;if(b.dataset.oldText){b.textContent=b.dataset.oldText;delete b.dataset.oldText;}});
  }
}
function fbOpenRecords() {
  const modal=document.getElementById("firebaseRecordsModal");
  modal.classList.remove("hidden");
  modal.setAttribute("aria-hidden","false");
  document.getElementById("fbSearchInput").value="";
  fbLoadRecords();
}
function fbCloseRecords() {
  const modal=document.getElementById("firebaseRecordsModal");
  modal.classList.add("hidden");
  modal.setAttribute("aria-hidden","true");
}
function fbEdit(idEncoded) {
  const id=decodeURIComponent(idEncoded);
  const d=fbRecords.find(x=>x._id===id);
  if(!d)return;
  fbEditingId=id;
  setData(d);
  fbCloseRecords();
  document.getElementById("entryForm")?.scrollIntoView({behavior:"smooth"});
  toastNotify("Record opened for editing. Changes will update this same Firebase record when you press Save Record in Firebase.");
}
function fbCopy(encoded) {
  const value=decodeURIComponent(encoded);
  navigator.clipboard?.writeText(value).then(()=>toastNotify("Share link copied.")).catch(()=>{const t=document.createElement("textarea");t.value=value;document.body.appendChild(t);t.select();document.execCommand("copy");t.remove();toastNotify("Share link copied.");});
}
function fbOpenShare(encoded){window.open(decodeURIComponent(encoded),"_blank","noopener");}
async function fbDeleteRecord(idEncoded) {
  const id=decodeURIComponent(idEncoded);
  const record=fbRecords.find(item=>item._id===id);
  if(!record) { toastNotify("This record is no longer in the current list. Refresh and try again."); return; }
  const label=String(record.applicant||record.facility||record.subscriptionNumber||record.serial||id);
  if(!confirm(`Delete this record permanently from Firebase?\n\n${label}\n\nThis cannot be undone.`)) return;
  try {
    await deleteDoc(doc(fbDb,"verificationRecords",id));
    fbRecords=fbRecords.filter(item=>item._id!==id);
    if(fbEditingId===id) fbEditingId=null;
    fbRenderRecords();
    toastNotify("Record deleted from Firebase.");
  } catch(err) {
    console.error("Firebase record deletion failed",err);
    toastNotify("Could not delete this record: "+(err?.message||"Check Firestore permissions and try again."));
  }
}
async function fbAddSample() {
  const stamp = Date.now();
  // A fresh sample starts blank. Chamber Name, Request Type, Request Status, Status Color, Subscription Number (20500), and current Creation Date/Time are filled.
  const nextSubscriptionNumber = "20500";
  const now = new Date();
  const pad2 = n => String(n).padStart(2, '0');
  const currentCreationDate = `${now.getFullYear()}-${pad2(now.getMonth() + 1)}-${pad2(now.getDate())}`;
  const currentCreationTime = `${pad2(now.getHours())}:${pad2(now.getMinutes())}`;
  const sample = {
    serial: nextSubscriptionNumber,
    subscriptionNumber: nextSubscriptionNumber,
    chamber: "ينبع",
    facility: "",
    subname: "",
    documentNumber: "",
    unified: "",
    request: "",
    cr: "",
    requestType: "تصديق المطبوعات الرسمية",
    applicant: "",
    amount: "",
    idNumber: "",
    service: "تصديق المطبوعات الرسمية",
    creationDate: currentCreationDate,
    creationTime: currentCreationTime,
    expiryDate: "",
    expiryTime: "",
    status: "قبول",
    statusColor: "#32c5cb",
    sampleRecord: true
  };
  const id = "sample_" + stamp;
  try {
    fbSetConnection("Creating sample…",true);
    await setDoc(doc(fbDb,"verificationRecords",id), {
      ...sample,
      createdAt: serverTimestamp(),
      updatedAt: serverTimestamp()
    });
    fbEditingId = null;
    await fbLoadRecords();
    document.getElementById("fbSearchInput").value = "";
    const card = [...document.querySelectorAll(".fb-card")].find(el => el.textContent.includes("Sample Record"));
    if (card) card.scrollIntoView({behavior:"smooth",block:"center"});
    toastNotify("New sample record created in Firebase. Subscription Number: " + nextSubscriptionNumber + ". It will appear as رقم العضوية on the verification page and in the share link.");
  } catch(err) {
    console.error("Could not create sample record",err);
    fbSetConnection("Sample creation failed",false);
    toastNotify("Could not create the sample record in Firebase. Check your internet connection and Firestore rules, then try again.");
  }
}
window.saveRecord=fbSaveRecord;
window.addEventListener('offline',()=>{fbSetConnection('Internet disconnected',false);});
window.addEventListener('online',()=>{fbLoadRecords();});
window.showSaved=fbOpenRecords;
window.fbLoadRecords=fbLoadRecords;
window.fbRenderRecords=fbRenderRecords;
window.fbCloseRecords=fbCloseRecords;
window.fbAddSample=fbAddSample;
window.fbEdit=fbEdit;
window.fbDeleteRecord=fbDeleteRecord;
window.fbFindByUnified=fbFindByUnified;
window.fbFindByIdNumber=fbFindByIdNumber;
window.fbPersistForShare=fbPersistForShare;
window.fbGetSharedRecord=async function(id){
  if(!id) throw new Error("Missing Firebase record ID.");
  const snap=await getDoc(doc(fbDb,"verificationRecords",id));
  if(!snap.exists()) throw new Error("This shared record was not found in Firebase.");
  return {...snap.data(),_id:snap.id};
};
// Legacy number-based lookup retained only for internal/manual searches, never for public share links.
window.fbFindSharedByNumbers=async function(documentNumber,subscriptionNumber){
  const norm=v=>String(v??"").trim();
  const dn=norm(documentNumber), sn=norm(subscriptionNumber);
  if(!dn || !sn) throw new Error("The verification link is missing its document or subscription number.");
  const snap=await getDocs(fbCollection);
  // Preserve compatibility with records created by earlier versions of the editor.
  // The share subscription number may be stored in any of these legacy fields.
  const found=snap.docs.find(item=>{
    const d=item.data();
    return norm(d.documentNumber)===dn && [d.application,d.subscriptionNumber,d.serial,d.serialNumber,d.serialNo,d.idNumber].some(v=>norm(v)===sn);
  });
  if(!found) throw new Error("No Firebase record matches this document number and subscription number.");
  return {...found.data(),_id:found.id};
};
// Search again from the public verification form using the entered reference/request
// number and membership/unified number. This searches Firestore, not only local data.
window.fbSearchVerification=async function(searchType, referenceValue, membershipValue){
  const norm=v=>String(v??'').replace(/[٠-٩]/g,ch=>String('٠١٢٣٤٥٦٧٨٩'.indexOf(ch))).replace(/[۰-۹]/g,ch=>String('۰۱۲۳۴۵۶۷۸۹'.indexOf(ch))).trim().toLowerCase().replace(/[\s\-‐‑‒–—_]/g,'');
  const ref=norm(referenceValue), member=norm(membershipValue);
  if(!ref || !member) return null;
  const snap=await getDocs(fbCollection);
  const found=snap.docs.find(item=>{
    const d=item.data();
    const refs=(searchType==='req'?[d.request,d.requestNumber,d.requestNo]:[d.documentNumber,d.referenceNumber,d.request,d.requestNumber,d.requestNo]).map(norm).filter(Boolean);
    const members=[d.membershipNumber,d.application,d.idNumber,d.subscriptionNumber,d.serial,d.serialNumber,d.serialNo,d.unified,d.cr].map(norm).filter(Boolean);
    return refs.includes(ref) && members.includes(member);
  });
  return found ? {...found.data(),_id:found.id} : null;
};
window.dispatchEvent(new Event("tujar-firebase-ready"));
window.fbCopy=fbCopy;
window.fbOpenShare=fbOpenShare;
document.getElementById("entryForm")?.addEventListener("reset",()=>{fbEditingId=null;});
window.addEventListener("keydown",e=>{if(e.key==="Escape")fbCloseRecords();});
window.addEventListener("load",async()=>{
  await fbLoadRecords();
  const serial=document.getElementById('serial');
  if(serial && !serial.value) serial.value=fbNextSerial();
  // Unified Number is now a manual field only.
  // Entering it will not search Firebase, load an existing record, or copy it into CR. 
});
</script>


<style>
#visitor{min-height:100vh;background:#f7f9fb;color:#252a31}

#visitor .site-header{min-height:74px;background:#fff;border-bottom:1px solid #edf0f2;display:flex;align-items:center;justify-content:space-between;padding:0 30px;gap:24px;direction:ltr;box-shadow:0 2px 8px #172b3608;position:relative;z-index:20}
#visitor .site-menu{position:relative;margin:0;flex:0 0 auto}
#visitor .site-menu summary{list-style:none;display:flex;align-items:center;gap:10px;cursor:pointer;padding:11px 16px;border:1px solid #e8edef;border-radius:12px;color:#20252b;font-size:15px;font-weight:700;background:#fff}
#visitor .site-menu summary::-webkit-details-marker{display:none}
#visitor .site-menu summary:hover{border-color:#009879;color:#009879}
#visitor .site-menu .menu-lines{font-size:20px;line-height:1}
#visitor .site-menu-dropdown{position:absolute;right:0;top:calc(100% + 10px);width:245px;max-width:80vw;background:#fff;border:1px solid #e8edef;border-radius:14px;box-shadow:0 12px 32px #172b3620;padding:8px;display:flex;flex-direction:column;gap:2px;direction:rtl;white-space:normal}
#visitor .site-menu-dropdown a{display:block;padding:12px 14px;border-radius:9px;color:#20252b;text-decoration:none;font-size:14px;font-weight:700}
#visitor .site-menu-dropdown a:hover{background:#eff8f6;color:#009879}
#visitor .site-logo{margin:0 auto;flex:0 0 auto}

#visitor .site-left{display:flex;align-items:center;gap:28px;white-space:nowrap}
#visitor .site-nav{display:flex;align-items:center;gap:42px;direction:rtl;white-space:nowrap}
#visitor .site-nav a{color:#20252b;text-decoration:none;font-size:15px;font-weight:700}
#visitor .site-nav a:hover{color:#009879}
#visitor .site-logo{display:flex;align-items:center;gap:10px;color:#009879;font-weight:800;line-height:1.1;text-align:right;white-space:nowrap}
#visitor .logo-mark{width:43px;height:38px;display:inline-block;position:relative}
#visitor .logo-mark:before,#visitor .logo-mark:after{content:"";position:absolute;background:#079b7b;transform:skewY(-27deg);border-radius:1px}
#visitor .logo-mark:before{width:13px;height:34px;right:2px;top:0}
#visitor .logo-mark:after{width:13px;height:25px;right:22px;top:10px}
#visitor .logo-words small{display:block;font-size:10px;font-weight:700;margin-top:3px}
#visitor .site-login,#visitor .site-language{border:0;background:transparent;color:#252a31;font-weight:700;font-size:14px;display:flex;align-items:center;gap:8px;padding:8px;cursor:pointer}
#visitor .site-language{direction:ltr;flex:0 0 auto;white-space:nowrap}
#visitor[dir="rtl"] .site-header{direction:rtl}
#visitor[dir="ltr"] .site-header{direction:ltr}
#visitor .site-header-language{display:flex;align-items:center;justify-content:center;min-width:74px}
#visitor .site-language svg{width:22px;height:22px;flex:none}
#visitor .preview-layout{max-width:1530px;margin:40px auto 24px;padding:0 20px;display:grid;grid-template-columns:minmax(350px,450px) minmax(0,1fr);gap:28px;direction:ltr;align-items:start}
#visitor .steps{grid-column:1;grid-row:1;background:#fff;border:1px solid #f0f2f4;border-radius:23px;box-shadow:0 5px 28px #172b360b;padding:26px 28px;min-height:210px}
#visitor .step{position:relative;display:flex;flex-direction:column;align-items:flex-end;text-align:right;padding:8px 50px 28px 0;border:0;font-size:16px;font-weight:700;min-height:91px;color:#272d34}
#visitor .step:last-child{padding-bottom:5px;min-height:54px}
#visitor .step .tick{position:absolute;right:0;top:3px;width:39px;height:39px;border-radius:50%;background:#147d56;color:#fff;font-size:20px;display:flex;align-items:center;justify-content:center;margin:0;z-index:1}
#visitor .step .tick.pending{background:#e5e7eb;color:#6b7280}
#visitor .verify-form{display:grid;gap:16px;direction:rtl;text-align:right;margin-top:8px}
#visitor[dir="ltr"] .verify-form{direction:ltr;text-align:left}
#visitor .verify-form label{font-size:14px;font-weight:700;color:#6b7280;display:block;margin-bottom:8px}
#visitor .verify-select{width:100%;border:1.5px solid #009b7b;border-radius:12px;padding:13px 16px;font-size:15px;font-weight:700;color:#111827;background:#fff;outline:none;cursor:pointer}
#visitor .verify-input-wrap{position:relative;display:flex;align-items:center}
#visitor .verify-input-icon{position:absolute;right:15px;color:#9ca3af;display:flex;align-items:center;pointer-events:none}
#visitor[dir="ltr"] .verify-input-icon{right:auto;left:15px}
#visitor .verify-input-icon svg{width:20px;height:20px;stroke:currentColor;fill:none;stroke-width:1.75;stroke-linecap:round;stroke-linejoin:round}
#visitor .verify-form input{width:100%;border:1px solid #e5e7eb;border-radius:12px;padding:14px 46px 14px 16px;font-size:15px;font-weight:700;color:#111827;outline:none;background:#fff}
#visitor[dir="ltr"] .verify-form input{padding:14px 16px 14px 46px}
#visitor .verify-form input:focus{border-color:#009b7b;box-shadow:0 0 0 3px rgba(0,155,123,.14)}
#visitor .verify-submit-row{display:flex;justify-content:flex-end;margin-top:6px}
#visitor .verify-submit-btn{background:transparent;border:0;color:#111827;font-size:16px;font-weight:800;padding:10px 18px;border-radius:10px;cursor:pointer}
#visitor .verify-submit-btn:hover{background:#f3f5f7;color:#009b7b}
#visitor .verify-error{color:#dc2626;font-size:13px;font-weight:700;display:none}
#visitor .verify-error.show{display:block}
#visitor .step:first-child:after{content:"";position:absolute;right:18px;top:40px;height:53px;width:2px;background:#147d56}
#visitor .step .muted{font-size:13px;margin-top:3px;color:#9299a1}
#visitor .preview-card{grid-column:2;grid-row:1;background:#fff;border:1px solid #f0f2f4;border-radius:24px;box-shadow:0 5px 28px #172b360b;padding:32px 36px 30px;min-width:0}
#visitor .preview-heading{display:flex;align-items:center;gap:16px;direction:rtl;margin-bottom:5px}
#visitor .preview-heading h2{font-size:23px;font-weight:600;margin:0;color:#282d33}
#visitor .back-circle{width:43px;height:43px;border-radius:50%;background:#f3f5f7;color:#4c5661;display:flex;align-items:center;justify-content:center;font-size:24px;flex:none}
#visitor .preview-intro{direction:rtl;text-align:right;color:#858c95;font-size:13px;line-height:1.8;margin:0 0 26px}
#visitor .preview-grid{display:grid;grid-template-columns:1fr 1fr;gap:25px 38px;margin:0 0 34px;direction:rtl}
#visitor .pv-item{position:relative;min-height:49px;padding:0 62px 0 0;text-align:right}
#visitor[dir="ltr"] .pv-item{padding:0 0 0 62px;text-align:left}
#visitor .pv-icon{position:absolute;right:0;top:0;width:49px;height:49px;border-radius:50%;background:#f4f6f7;color:#374151;display:flex;align-items:center;justify-content:center}
#visitor[dir="ltr"] .pv-icon{right:auto;left:0}
#visitor .pv-icon svg{width:22px;height:22px;stroke:currentColor;fill:none;stroke-width:1.75;stroke-linecap:round;stroke-linejoin:round}
#visitor .pv-label{font-size:13px;color:#969da5;margin-bottom:3px}
#visitor .pv-value{font-size:16px;color:#272d34;line-height:1.55;overflow-wrap:anywhere}
#visitor .pv-status{display:flex;gap:8px;flex-wrap:wrap;justify-content:flex-start}
#visitor .pv-status span{display:inline-flex;align-items:center;gap:6px;font-size:13px;border-radius:18px;background:#e9fbf3;color:#087b56;padding:5px 14px;font-weight:700}
#visitor .pv-dot{width:7px;height:7px;border-radius:50%;background:#087b56;display:inline-block}
#visitor .preview-actions{display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-top:8px;direction:rtl}
#visitor .preview-actions a,#visitor .preview-actions button{border-radius:10px;padding:15px 12px;text-align:center;font-size:15px;font-weight:700;text-decoration:none;min-height:54px}
#visitor .official{background:#009b7b;color:white}
#visitor .reverify{background:#f1f3f5;color:#303840}
#visitor .notice{font-size:11px;color:#8b9299;background:#fafbfc;border:1px solid #eef0f2;padding:9px 12px;border-radius:9px;margin-top:16px;line-height:1.6;text-align:right}
#visitor>footer{color:#b4bbc2;padding:15px}
#visitor .site-footer{background:#f7f8fa;border-top:1px solid #e6eaee;margin-top:0;padding:34px 30px 28px;direction:rtl;color:#4b5563;position:relative}
#visitor[dir="ltr"] .site-footer{direction:ltr}
#visitor .page-skyline{width:100%;height:135px;margin-top:26px;background:transparent url("data:image/jpeg;base64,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") center bottom/cover no-repeat;mix-blend-mode:multiply;opacity:.72;pointer-events:none}
#visitor .footer-inner{max-width:1280px;margin:0 auto;display:grid;grid-template-columns:1fr;gap:26px;text-align:right}
#visitor[dir="ltr"] .footer-inner{text-align:left}
#visitor .footer-col h4{margin:0 0 14px;padding-bottom:10px;border-bottom:1px solid #e5e7eb;font-size:16px;font-weight:800;color:#111827}
#visitor .footer-col ul{list-style:none;margin:0;padding:0;display:grid;gap:12px}
#visitor .footer-col a{color:#4b5563;text-decoration:none;font-size:14px;font-weight:600;transition:color .15s}
#visitor .footer-col a:hover{color:#009879}
#visitor .footer-col a.footer-email{color:#1d4ed8;text-decoration:underline}
#visitor .footer-logos{max-width:1280px;margin:34px auto 20px;display:flex;justify-content:center;align-items:center;gap:34px;flex-wrap:wrap}
#visitor .footer-logo-box{display:flex;flex-direction:column;align-items:center;gap:6px;text-align:center;color:#1f2937;font-size:12px;font-weight:700}
#visitor .footer-bottom{max-width:1280px;margin:0 auto;text-align:center;display:grid;gap:6px;font-size:13px;color:#4b5563}
#visitor .footer-bottom strong{color:#111827;font-weight:800}
#visitor .footer-sub{font-size:12px;color:#6b7280}
#visitor .chat-fab{position:fixed;right:18px;bottom:18px;width:54px;height:54px;border-radius:50%;background:#0e8755;color:#fff;display:flex;align-items:center;justify-content:center;box-shadow:0 8px 22px rgba(14,135,85,.32);font-size:24px;z-index:40;text-decoration:none}
#visitor .chat-fab:hover{background:#0b6e45}
#visitor *{font-family:"IBM Plex Sans Arabic",sans-serif}
@media(max-width:900px){
 #visitor .site-header{padding:12px 16px;flex-wrap:wrap;gap:10px}
 #visitor .site-menu-dropdown{right:0}
 #visitor .preview-layout{grid-template-columns:1fr;margin:20px auto;padding:0 14px;gap:16px}
 #visitor .preview-card{grid-column:1;grid-row:1;padding:24px 22px}
 #visitor .steps{grid-column:1;grid-row:2;min-height:auto}
}
@media(max-width:560px){
 #visitor .site-footer{padding:24px 16px 24px}
 #visitor .page-skyline{width:100%;height:135px;margin-top:26px;background:transparent url("data:image/jpeg;base64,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") center bottom/cover no-repeat;mix-blend-mode:multiply;opacity:.72;pointer-events:none}
 #visitor .footer-inner{grid-template-columns:1fr;gap:22px}
 #visitor .site-left{gap:8px}
 #visitor .site-login,#visitor .site-language{font-size:12px;padding:5px}
 #visitor .site-menu summary{font-size:13px;padding:9px 12px}
 #visitor .site-logo{font-size:12px}
 #visitor .logo-mark{transform:scale(.8);width:34px}
 #visitor .preview-layout{padding:0 10px;margin:14px auto}
 #visitor .preview-card{padding:20px 16px;border-radius:18px}
 #visitor .preview-heading h2{font-size:19px}
 #visitor .preview-intro{font-size:12px}
 #visitor .preview-grid{grid-template-columns:1fr;gap:19px;margin-bottom:25px}
 #visitor .preview-actions{grid-template-columns:1fr;gap:10px}
 #visitor .steps{padding:20px}
}
#visitor .site-header{position:relative;overflow:visible}#resultLoader{position:absolute;top:calc(100% + 4px);left:50%;transform:translateX(-50%);z-index:10000;width:58px;height:58px;min-height:58px;display:flex;align-items:center;justify-content:center;margin:0;padding:0;background:transparent!important;opacity:1;backdrop-filter:none;-webkit-backdrop-filter:none;border:0;border-radius:50%;pointer-events:none}
#resultLoader{position:absolute!important;top:calc(100% + 4px)!important;bottom:auto!important;left:50%!important;transform:translateX(-50%)!important;margin:0!important;}
#resultLoader .loader-circle{width:50px;height:50px;border-radius:50%;border:4px solid #e6f5f1;border-top-color:#009b7b;border-right-color:#009b7b;animation:tujarSpin .85s linear infinite;box-shadow:0 8px 28px rgba(0,155,123,.14);position:relative}
#resultLoader .loader-circle:after{content:"";position:absolute;inset:10px;border-radius:50%;border:3px solid transparent;border-bottom-color:#009b7b;animation:tujarSpin 1.25s linear infinite reverse}
#resultLoader.hidden{display:none!important}
#visitor #resultLoader.hidden{display:none!important}
/* A deleted or missing shared record must show a clear Arabic empty-state message, not a tiny loader. */
#resultLoader.no-data-state{position:fixed!important;top:50%!important;left:50%!important;bottom:auto!important;transform:translate(-50%,-50%)!important;width:auto!important;height:auto!important;min-width:230px!important;min-height:0!important;display:flex!important;align-items:center!important;justify-content:center!important;padding:22px 30px!important;background:#fff!important;border:1px solid #e5e7eb!important;border-radius:16px!important;box-shadow:0 12px 40px rgba(16,24,40,.16)!important;color:#344054!important;font-family:inherit!important;font-size:22px!important;font-weight:800!important;line-height:1.6!important;text-align:center!important;pointer-events:auto!important;z-index:99999!important;backdrop-filter:none!important;-webkit-backdrop-filter:none!important}
#resultLoader.no-data-state .loader-circle{display:none!important}
@media print{
 #visitor .site-header,#visitor .steps,#visitor .preview-actions,#visitor .notice,#visitor .page-skyline,#visitor .site-footer,#visitor .chat-fab,#visitor>footer{display:none!important}
 #visitor .preview-layout{display:block;margin:0;padding:0}
 #visitor .preview-card{box-shadow:none;border:0}
}
</style>

<div id="visitor" class="hidden">
<header class="site-header">
  <details class="site-menu" dir="rtl">
    <summary aria-label="فتح قائمة المنصة"><span class="menu-lines" aria-hidden="true">☰</span><span>القائمة</span></summary>
    <nav class="site-menu-dropdown" aria-label="روابط المنصة">
      <a href="https://tujar.fsc.org.sa/" target="_blank" rel="noopener" data-ar="عن المنصة" data-en="About Platform">عن المنصة</a>
      <a href="https://tujar.fsc.org.sa/" target="_blank" rel="noopener" data-ar="كيف تبدأ" data-en="How to Start">كيف تبدأ</a>
      <a href="https://tujar.fsc.org.sa/" target="_blank" rel="noopener" data-ar="لمن المنصة" data-en="Who It's For">لمن المنصة</a>
      <a href="https://tujar.fsc.org.sa/" target="_blank" rel="noopener" data-ar="الخدمات" data-en="Services">الخدمات</a>
      <a href="https://tujar.fsc.org.sa/document-verification" target="_blank" rel="noopener" data-ar="التحقق من الوثائق" data-en="Document Verification">التحقق من الوثائق</a>
      <a href="https://tujar.fsc.org.sa/" target="_blank" rel="noopener" data-ar="تسجيل الدخول" data-en="Login">تسجيل الدخول</a>
    </nav>
  </details>
  <a class="site-logo" href="https://tujar.fsc.org.sa/" target="_blank" rel="noopener" style="text-decoration:none"><span class="logo-words">منصة تجار<small>Tujar</small></span><span class="logo-mark" aria-hidden="true"></span></a>
  <button class="site-language site-header-language" type="button" onclick="toggleVisitorLanguage()" aria-label="Change language"><span aria-hidden="true">文A</span><span id="visitorLanguageLabel"></span></button>
</header>
<div id="resultLoader" class="hidden" aria-label="Loading verification result">
  <div class="loader-circle" aria-hidden="true"></div>
</div>
<div class="preview-layout" id="previewLayout">
  <aside class="steps">
    <div class="step"><span class="tick">✓</span><span data-ar="الاستعلام بالرقم المرجعي" data-en="Search by reference number">الاستعلام بالرقم المرجعي</span><div class="muted" data-ar="البحث عن وثيقة" data-en="Search for a document">البحث عن وثيقة</div></div>
    <div class="step"><span class="tick" id="step2Tick">✓</span><span data-ar="التحقق من بيانات الوثيقة وتحميلها" data-en="Verify and download document">التحقق من بيانات الوثيقة وتحميلها</span></div>
  </aside>
  <main class="preview-card" id="verifyResultCard">
    <div class="preview-heading"><button id="officialHeadingLink" type="button" onclick="openVerifySearch(event)" style="display:flex;align-items:center;gap:16px;color:inherit;text-decoration:none;background:transparent;border:0;padding:0;cursor:pointer"><span class="back-circle" aria-hidden="true">←</span><h2 data-ar="نتيجة التحقق من الوثائق" data-en="Document Verification Result">نتيجة التحقق من الوثائق</h2></button></div>
    <p class="muted preview-intro" data-ar="خدمة تتيح التحقق من الوثائق التي تم تصديقها إلكترونياً عبر بوابة خدمات المشتركين، وللتحقق من شهادة الاشتراك الرجاء إدخال الرقم المرجعي أو رقم الطلب الخاص بالوثيقة." data-en="A service that allows verifying electronically attested documents via the Subscribers Services Portal. To verify a subscription certificate, please enter the document reference or request number.">خدمة تتيح التحقق من الوثائق التي تم تصديقها إلكترونياً عبر بوابة خدمات المشتركين، وللتحقق من شهادة الاشتراك الرجاء إدخال الرقم المرجعي أو رقم الطلب الخاص بالوثيقة.</p>
    <div class="preview-grid" id="previewGrid"></div>
    <div class="preview-actions">
      <button class="official" id="publicDownloadButton" type="button" onclick="runDocumentAction(3)" data-ar="تحميل الوثيقة" data-en="Download Document">تحميل الوثيقة</button>
      <button class="reverify" id="officialLink" type="button" onclick="openVerifySearch(event)" data-ar="إعادة تحقق" data-en="Re-verify">إعادة تحقق</button>
    </div>
  </main>
  <main class="preview-card hidden" id="verifySearchCard">
    <div class="preview-heading"><button type="button" onclick="cancelVerifySearch()" style="border:0;background:transparent;padding:0;display:flex;align-items:center;gap:16px;color:inherit;cursor:pointer"><span class="back-circle" aria-hidden="true">←</span><h2 data-ar="التحقق من الوثائق" data-en="Document Verification">التحقق من الوثائق</h2></button></div>
    <p class="muted preview-intro" data-ar="خدمة تتيح التحقق من الوثائق التي تم تصديقها إلكترونياً عبر بوابة خدمات المشتركين. وللتحقق من شهادة الاشتراك الرجاء إدخال الرقم المرجعي أو رقم الطلب الخاص بالوثيقة." data-en="A service that allows verifying electronically attested documents via the Subscribers Services Portal. To verify a subscription certificate, please enter the document reference or request number.">خدمة تتيح التحقق من الوثائق التي تم تصديقها إلكترونياً عبر بوابة خدمات المشتركين. وللتحقق من شهادة الاشتراك الرجاء إدخال الرقم المرجعي أو رقم الطلب الخاص بالوثيقة.</p>
    <form class="verify-form" onsubmit="submitVerifySearch(event)">
      <div>
        <label for="verifySearchType" data-ar="بحث بأستخدام" data-en="Search By">بحث بأستخدام</label>
        <select id="verifySearchType" class="verify-select" onchange="updateVerifySearchLabel()">
          <option value="ref" data-ar="الرقم المرجعي" data-en="Reference Number">الرقم المرجعي</option>
          <option value="req" data-ar="رقم الطلب" data-en="Request Number">رقم الطلب</option>
        </select>
      </div>
      <div>
        <label id="verifySearchInputLabel" for="verifySearchInput" data-ar="الرقم المرجعي" data-en="Reference Number">الرقم المرجعي</label>
        <div class="verify-input-wrap">
          <span class="verify-input-icon" aria-hidden="true"><svg viewBox="0 0 24 24"><path d="M4 6h1.5v4M4 10h3M4 15.5a1.5 1.5 0 0 1 3 0c0 1.5-3 2.5-3 3.5h3M10 7h10M10 12h10M10 17h10"></path></svg></span>
          <input id="verifySearchInput" type="text" autocomplete="off" placeholder="205-14995">
        </div>
      </div>
      <div>
        <label for="verifySearchMemberInput" data-ar="رقم العضوية / الرقم الموحد" data-en="Membership / Unified Number">رقم العضوية / الرقم الموحد</label>
        <div class="verify-input-wrap">
          <span class="verify-input-icon" aria-hidden="true"><svg viewBox="0 0 24 24"><circle cx="9" cy="8" r="3.5"></circle><path d="M3 19a6 6 0 0 1 12 0M16 8h5M16 12h4"></path></svg></span>
          <input id="verifySearchMemberInput" type="text" autocomplete="off" value="20500" placeholder="20500">
        </div>
      </div>
      <div id="verifySearchError" class="verify-error" data-ar="البيانات المدخلة غير مطابقة. يرجى التأكد من الرقم المرجعي ورقم العضوية / الرقم الموحد." data-en="Entered details do not match. Please check the reference number and membership/unified number.">البيانات المدخلة غير مطابقة. يرجى التأكد من الرقم المرجعي ورقم العضوية / الرقم الموحد.</div>
      <div class="verify-submit-row">
        <button class="verify-submit-btn" type="submit" data-ar="بحث" data-en="Search">بحث</button>
      </div>
    </form>
  </main>
</div>
<div class="page-skyline" aria-hidden="true"></div>
<footer class="site-footer">
  <div class="footer-inner">
    <div class="footer-col">
      <h4 data-ar="أقسام مهمة" data-en="Important Sections">أقسام مهمة</h4>
      <ul>
        <li><a href="https://tujar.fsc.org.sa/" target="_blank" rel="noopener" data-ar="الأسئلة الشائعة" data-en="FAQ">الأسئلة الشائعة</a></li>
        <li><a href="https://tujar.fsc.org.sa/" target="_blank" rel="noopener" data-ar="سياسة الخصوصية" data-en="Privacy Policy">سياسة الخصوصية</a></li>
        <li><a href="https://tujar.fsc.org.sa/" target="_blank" rel="noopener" data-ar="الشروط والأحكام" data-en="Terms &amp; Conditions">الشروط والأحكام</a></li>
      </ul>
    </div>
    <div class="footer-col">
      <h4 data-ar="روابط أخرى" data-en="Other Links">روابط أخرى</h4>
      <ul>
        <li><a class="footer-email" href="mailto:HD@elm.sa">HD@elm.sa</a></li>
      </ul>
    </div>
    <div class="footer-col">
      <h4 data-ar="روابط خارجية" data-en="External Links">روابط خارجية</h4>
      <ul>
        <li><a href="https://mc.gov.sa/" target="_blank" rel="noopener" data-ar="وزارة التجارة" data-en="Ministry of Commerce">وزارة التجارة</a></li>
        <li><a href="https://mim.gov.sa/" target="_blank" rel="noopener" data-ar="وزارة الصناعة والثروة المعدنية" data-en="Ministry of Industry and Mineral Resources">وزارة الصناعة والثروة المعدنية</a></li>
        <li><a href="https://zatca.gov.sa/" target="_blank" rel="noopener" data-ar="هيئة الزكاة والضريبة والجمارك" data-en="Zakat, Tax and Customs Authority">هيئة الزكاة والضريبة والجمارك</a></li>
        <li><a href="https://hrsd.gov.sa/" target="_blank" rel="noopener" data-ar="الموارد البشرية والتنمية الاجتماعية" data-en="Human Resources and Social Development">الموارد البشرية والتنمية الاجتماعية</a></li>
      </ul>
    </div>
  </div>
  <div class="footer-logos">
    <a class="footer-logo-box" href="https://fsc.org.sa/" target="_blank" rel="noopener" style="text-decoration:none">
      <img src="data:image/png;base64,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" alt="اتحاد الغرف التجارية السعودية" style="height:56px;width:auto;display:block;mix-blend-mode:multiply">
      <span style="color:#008575" data-ar="اتحاد الغرف التجارية السعودية" data-en="Federation of Saudi Chambers">اتحاد الغرف التجارية السعودية</span>
    </a>
    <a class="footer-logo-box" href="https://mc.gov.sa/" target="_blank" rel="noopener" style="text-decoration:none">
      <img src="data:image/png;base64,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" alt="وزارة التجارة" style="height:56px;width:auto;display:block;mix-blend-mode:multiply">
      <span data-ar="وزارة التجارة" data-en="Ministry of Commerce">وزارة التجارة</span>
    </a>
  </div>
  <div class="footer-bottom">
    <strong data-ar="اتحاد الغرف السعودية. جميع الحقوق محفوظة © 2026" data-en="Federation of Saudi Chambers. All rights reserved © 2026">اتحاد الغرف السعودية. جميع الحقوق محفوظة © 2026</strong>
    <div class="footer-sub" data-ar="موقع حكومي مسجّل لدى هيئة الحكومة الرقمية" data-en="Registered government website with Digital Government Authority">موقع حكومي مسجّل لدى هيئة الحكومة الرقمية</div>
  </div>
</footer>
<a class="chat-fab" href="https://tujar.fsc.org.sa/" target="_blank" rel="noopener" aria-label="الدعم المباشر" title="الدعم المباشر">💬</a>
</div>

<script>

const ids=['serial','application','chamber','facility','subname','documentNumber','unified','request','cr','requestType','applicant','amount','idNumber','service','docType','creationDate','creationTime','expiryDate','expiryTime','status','statusColor'];
const labels={
 chamber:['اسم الغرفة','Chamber Name'],facility:['اسم المنشأة','Facility Name'],subname:['الاسم الفرعي','Facility Sub-Name'],
 documentNumber:['رقم الوثيقة','Document Number'],unified:['الرقم الموحد','Unified Number'],request:['رقم الطلب','Request Number'],
 cr:['السجل التجاري','Commercial Registration'],requestType:['نوع الطلب','Request Type'],applicant:['مقدم الطلب','Applicant'],
 amount:['مبلغ الطلب','Amount'],idNumber:['رقم العضوية','Membership Number'],service:['الخدمة','Service'],docType:['نوع الوثيقة','Document Type'],
 creationDate:['تاريخ ووقت الإنشاء','Creation Date'],creationTime:['وقت الإنشاء','Creation Time'],expiryDate:['تاريخ الصلاحية','Expiry Date'],
 expiryTime:['وقت الصلاحية','Expiry Time'],status:['حالة الوثيقة','Document Status']
};
let current={},locked=false,lang='en';
function val(id){return document.getElementById(id)?.value||''}
function getData(){let d={};ids.forEach(id=>d[id]=val(id));d.subscriptionNumber=d.serial;d.membershipNumber=String(d.application||'').trim();d.service=d.requestType;return d}
function setData(d){ids.forEach(id=>{let e=document.getElementById(id);if(e&&d[id]!=null)e.value=d[id]});const serialInput=document.getElementById('serial');if(serialInput&&d.subscriptionNumber!=null)serialInput.value=d.subscriptionNumber;const membership=String(d.membershipNumber||d.application||d.idNumber||'').trim();const appInput=document.getElementById('application');if(appInput&&membership)appInput.value=membership;const memInput=document.getElementById('verifySearchMemberInput');if(memInput)memInput.value=String(d.subscriptionNumber||d.serial||'').trim();const crInput=document.getElementById('cr');if(crInput&&(!d.cr&&d.unified!=null))crInput.value=d.unified;const serviceInput=document.getElementById('service');if(serviceInput)serviceInput.value=d.requestType||d.service||'';syncStatus()}
function syncStatus(){let c=val('statusColor')||'#32c5cb';document.getElementById('statusHex').value=c.toUpperCase();document.getElementById('statusLive').textContent=val('status')||'—';document.getElementById('statusLive').style.color=c}
document.getElementById('serial')?.addEventListener('input',e=>{const mem=document.getElementById('verifySearchMemberInput');if(mem)mem.value=e.target.value;});
document.getElementById('unified')?.addEventListener('input',e=>{const cr=document.getElementById('cr');if(cr)cr.value=e.target.value;});
document.getElementById('status').addEventListener('input',syncStatus);
document.getElementById('statusColor').addEventListener('input',syncStatus);
document.getElementById('idNumber')?.addEventListener('blur',e=>{
  const value=String(e.target.value||'').trim();
  if(value && window.fbFindByIdNumber) window.fbFindByIdNumber(value).catch(err=>{
    console.error('Duplicate ID lookup failed',err);
    fbSetConnection('Could not check duplicate ID',false);
  });
});
document.getElementById('statusHex').addEventListener('change',e=>{if(/^#[0-9a-f]{6}$/i.test(e.target.value)){document.getElementById('statusColor').value=e.target.value;syncStatus()}});
function todayDefaults(){let n=new Date(),p=n=>String(n).padStart(2,'0');let date=`${n.getFullYear()}-${p(n.getMonth()+1)}-${p(n.getDate())}`;document.getElementById('creationDate').value=date;document.getElementById('creationTime').value=`${p(n.getHours())}:${p(n.getMinutes())}`;let exp=new Date(n);exp.setMonth(exp.getMonth()+9);document.getElementById('expiryDate').value=`${exp.getFullYear()}-${p(exp.getMonth()+1)}-${p(exp.getDate())}`}
function setLang(l,b){lang=l;document.querySelectorAll('.langs button').forEach(x=>x.classList.remove('active'));if(b)b.classList.add('active');const dir=l==='ar'?'rtl':'ltr';document.documentElement.dir=dir;document.documentElement.lang=l;const visitor=document.getElementById('visitor');if(visitor)visitor.dir=dir;const label=document.getElementById('visitorLanguageLabel');if(label)label.textContent=l==='ar'?'English':(l==='ur'?'عربي':'عربي');}
function toggleVisitorLanguage(){const next=lang==='ar'?'en':'ar';setLang(next,null);}
function toggleLock(){locked=!locked;document.querySelectorAll('#entryForm input,#entryForm select').forEach(e=>e.disabled=locked);event?.target&&(event.target.textContent=locked?'🔓 Unlock':'🔒 Lock')}
function saveRecordLocalLegacy(){let d=getData();if(!d.serial.trim()||!d.documentNumber.trim()){toastNotify('Please enter the required serial number and document number.');return}let list=JSON.parse(localStorage.getItem('tujarIndependentRecords')||'[]');let i=list.findIndex(x=>x.serial===d.serial);if(i>=0)list[i]=d;else list.unshift(d);localStorage.setItem('tujarIndependentRecords',JSON.stringify(list));current=d;document.getElementById('count').textContent=list.length;toastNotify('Record saved in this browser.');}
function showSaved(){let p=document.getElementById('savedPanel');p.classList.toggle('hidden');let list=JSON.parse(localStorage.getItem('tujarIndependentRecords')||'[]');document.getElementById('count').textContent=list.length;document.getElementById('records').innerHTML=list.length?list.map((d,i)=>`<div class="record"><div><b>${esc(d.documentNumber)}</b><br><small>${esc(d.applicant)} · ${esc(d.serial)}</small></div><div class="actions" style="margin:0"><button class="btn btn-light" onclick="loadRecord(${i})">Edit</button><button class="btn btn-primary" onclick="makeShare(${i})">Share</button></div></div>`).join(''):'<p class="muted">No saved records yet.</p>'}
function loadRecord(i){let list=JSON.parse(localStorage.getItem('tujarIndependentRecords')||'[]');if(list[i]){setData(list[i]);window.scrollTo({top:0,behavior:'smooth'})}}
function encodeData(d){let bytes=new TextEncoder().encode(JSON.stringify(d));let bin='';bytes.forEach(b=>bin+=String.fromCharCode(b));return btoa(bin).replace(/\+/g,'-').replace(/\//g,'_').replace(/=+$/,'')}
function decodeData(s){let bin=atob(s.replace(/-/g,'+').replace(/_/g,'/'));let bytes=Uint8Array.from(bin,c=>c.charCodeAt(0));return JSON.parse(new TextDecoder().decode(bytes))}
async function makeShare(i){try{let d=getData();if(typeof i==='number'){let list=JSON.parse(localStorage.getItem('tujarIndependentRecords')||'[]');d=list[i]||d}if(!d.documentNumber||!(d.subscriptionNumber||d.serial)){toastNotify('Enter both the Document Number and Subscription Number first.');return}if(window.fbPersistForShare){d=await window.fbPersistForShare(d)}if(!d._id)throw new Error('Firebase did not return a record ID. Please save again.');const subscriptionNumber=String(d.subscriptionNumber||d.serial||'').trim();const membershipNumber=String(d.membershipNumber||d.application||'').trim();const url='https://tujar-fsc-sa.github.io/tujar-verification/?recordId='+encodeURIComponent(d._id)+'&documentNumber='+encodeURIComponent(d.documentNumber)+'&subscriptionNumber='+encodeURIComponent(subscriptionNumber)+'&membershipNumber='+encodeURIComponent(membershipNumber);document.getElementById('shareUrl').value=url;document.getElementById('shareOutput').classList.remove('hidden');document.getElementById('shareOutput').scrollIntoView({behavior:'smooth'});toastNotify('Record saved in Firebase and verification share link created.')}catch(e){console.error(e);toastNotify('Could not save and create share link: '+e.message)}}
async function copyShare(){
 const e=document.getElementById('shareUrl');
 if(!e||!e.value){toastNotify('Save this verification record first to create its share link.');return;}
 e.select();
 try{if(navigator.clipboard?.writeText)await navigator.clipboard.writeText(e.value);else document.execCommand('copy');}
 catch(_){document.execCommand('copy');}
 toastNotify('Share link copied. Now attach the file for this verification record.');
 openDocumentFilePage();
}
function openShare(){location.href=document.getElementById('shareUrl').value}
function esc(s){return String(s??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]))}
function dateFmt(s){if(!s)return'—';let [y,m,d]=s.split('-');return `${m}/${d}/${y}`}
function timeFmt(t){if(!t)return'';let [h,m]=t.split(':').map(Number);if(Number.isNaN(h))return t;let suffix=h>=12?'م':'ص';let h12=h%12||12;return `${h12}:${String(m).padStart(2,'0')}${suffix}`}
const pvIcons={
 chamber:'<svg viewBox="0 0 24 24"><path d="M5 21V5a2 2 0 0 1 2-2h6a2 2 0 0 1 2 2v16M3 21h18M9 7h2m-2 4h2m-2 4h2M15 9h3a1 1 0 0 1 1 1v11"/></svg>',
 service:'<svg viewBox="0 0 24 24"><path d="M14 3H7a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V8z"/><path d="M14 3v5h5M9 13h6M9 17h4"/></svg>',
 list:'<svg viewBox="0 0 24 24"><path d="M4 6h1.5v4M4 10h3M4 15.5a1.5 1.5 0 0 1 3 0c0 1.5-3 2.5-3 3.5h3M10 7h10M10 12h10M10 17h10"/></svg>',
 applicant:'<svg viewBox="0 0 24 24"><circle cx="9" cy="8" r="3.5"/><path d="M3 19a6 6 0 0 1 12 0M16 8h5M16 12h4"/></svg>',
 facility:'<svg viewBox="0 0 24 24"><path d="M4 21V7a2 2 0 0 1 2-2h5v16M11 10h6a2 2 0 0 1 2 2v9M2 21h20M7.5 9h1M7.5 13h1M14.5 14h1M14.5 17h1"/></svg>',
 calendar:'<svg viewBox="0 0 24 24"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M16 3v4M8 3v4M3 10h18M8 14h.01M12 14h.01M16 14h.01M8 18h.01M12 18h.01"/></svg>',
 check:'<svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M8.5 12.5l2.5 2.5 4.5-5"/></svg>'
};
function updateVerifySearchLabel(){
  const type=document.getElementById('verifySearchType')?.value||'ref';
  const lbl=document.getElementById('verifySearchInputLabel');
  if(!lbl)return;
  if(type==='req'){
    lbl.dataset.ar='رقم الطلب';
    lbl.dataset.en='Request Number';
  }else{
    lbl.dataset.ar='الرقم المرجعي';
    lbl.dataset.en='Reference Number';
  }
  lbl.textContent=lbl.dataset[visitorCurrentLang]||lbl.dataset.ar;
}
function openVerifySearch(e){
  if(e){e.preventDefault();e.stopPropagation();}
  // The record has already been decoded, so the share hash is no longer needed.
  try { history.replaceState(null, '', location.pathname + location.search); } catch (_) {}

  const resultCard=document.getElementById('verifyResultCard');
  const searchCard=document.getElementById('verifySearchCard');
  const step=document.getElementById('step2Tick');
  const error=document.getElementById('verifySearchError');
  if(!resultCard || !searchCard) return false;
  resultCard.classList.add('hidden');
  searchCard.classList.remove('hidden');
  if(step){step.classList.add('pending');step.textContent='2';}
  if(error)error.classList.remove('show');
  if(typeof updateVerifySearchLabel==='function')updateVerifySearchLabel();
  const inp=document.getElementById('verifySearchInput');
  const mem=document.getElementById('verifySearchMemberInput');
  // Require the visitor to enter both values again; do not silently prefill either field.
  inp.value='';
  if(mem)mem.value='';
  inp.focus();
}
window.openVerifySearch = openVerifySearch;
function cancelVerifySearch(){
  document.getElementById('verifySearchCard').classList.add('hidden');
  document.getElementById('verifyResultCard').classList.remove('hidden');
  document.getElementById('step2Tick').classList.remove('pending');
  document.getElementById('step2Tick').textContent='✓';
}
function normalizeVerifyValue(value){
  return String(value ?? '')
    .replace(/[٠-٩]/g, ch => String('٠١٢٣٤٥٦٧٨٩'.indexOf(ch)))
    .replace(/[۰-۹]/g, ch => String('۰۱۲۳۴۵۶۷۸۹'.indexOf(ch)))
    .trim().toLowerCase().replace(/[\s\-‐‑‒–—_]/g,'');
}
function recordMatchesSearch(rec,type,q,m){
  if(!rec)return false;
  const qn=normalizeVerifyValue(q), mn=normalizeVerifyValue(m);
  if(!qn || !mn)return false;
  const refs=(type==='req'?[rec.request,rec.requestNumber,rec.requestNo]:[rec.documentNumber,rec.referenceNumber,rec.request,rec.requestNumber,rec.requestNo]);
  const members=[rec.subscriptionNumber,rec.serial,rec.serialNumber,rec.serialNo,rec.membershipNumber,rec.application,rec.idNumber,rec.unified,rec.cr];
  return refs.some(v=>normalizeVerifyValue(v)===qn) && members.some(v=>normalizeVerifyValue(v)===mn);
}
async function submitVerifySearch(e){
  if(e)e.preventDefault();
  const type=document.getElementById('verifySearchType')?.value||'ref';
  const q=(document.getElementById('verifySearchInput')?.value||'').trim();
  const m=(document.getElementById('verifySearchMemberInput')?.value||'').trim();
  const errEl=document.getElementById('verifySearchError');
  if(!q || !m){
    errEl.textContent='يرجى إدخال الرقم المرجعي ورقم العضوية / الرقم الموحد بشكل صحيح.';
    errEl.classList.add('show');return;
  }
  errEl.classList.remove('show');
  let match=null;
  try{
    if(recordMatchesSearch(current,type,q,m)) match=current;
    if(!match && typeof window.fbSearchVerification==='function') match=await window.fbSearchVerification(type,q,m);
    if(!match){
      const list=JSON.parse(localStorage.getItem('tujarIndependentRecords')||'[]');
      match=list.find(x=>recordMatchesSearch(x,type,q,m))||null;
    }
  }catch(err){
    console.error('Verification search failed:',err);
    errEl.textContent='تعذر التحقق حالياً. يرجى المحاولة مرة أخرى بعد التأكد من الاتصال.';
    errEl.classList.add('show');return;
  }
  if(!match){
    errEl.textContent='البيانات المدخلة غير مطابقة. يرجى التأكد من الرقم المرجعي ورقم العضوية / الرقم الموحد.';
    errEl.classList.add('show');return;
  }
  errEl.classList.remove('show');
  current=match;
  runLoader(()=>{
    document.getElementById('verifySearchCard').classList.add('hidden');
    document.getElementById('verifyResultCard').classList.remove('hidden');
    document.getElementById('step2Tick').classList.remove('pending');
    document.getElementById('step2Tick').textContent='✓';
    renderPreview(match);
  });
}

function renderPreview(d){
  // Reveal the visitor shell, then play the original second result-loader animation.
  const editor=document.getElementById('editor');
  const visitor=document.getElementById('visitor');
  const layout=document.getElementById('previewLayout');
  const resultLoader=document.getElementById('resultLoader');
  // Attach the second loader to the header and place it in the gap
  // directly below the Tujar logo (the red-circled position).
  const visitorHeader=document.querySelector('#visitor .site-header');
  if(resultLoader && visitorHeader && resultLoader.parentElement !== visitorHeader){
    visitorHeader.appendChild(resultLoader);
  }
  const pageLoader=document.getElementById('pageLoader');
  const resultCard=document.getElementById('verifyResultCard');
  const searchCard=document.getElementById('verifySearchCard');
  if(editor)editor.classList.add('hidden');
  if(visitor)visitor.classList.remove('hidden');
  // Public-link initialization hides the result card while Firebase loads.
  // Always reveal the result card once a record has been successfully rendered.
  if(resultCard)resultCard.classList.remove('hidden');
  if(searchCard)searchCard.classList.add('hidden');
  if(pageLoader)pageLoader.classList.add('hidden','fade-out');

  current=d;
  const memInput=document.getElementById('verifySearchMemberInput');
  if(memInput){const subVal=String(d?.membershipNumber||d?.application||d?.idNumber||d?.subscriptionNumber||d?.serial||'').trim();if(subVal)memInput.value=subVal;}
  const keys=['chamber','service','documentNumber','request','applicant','facility','idNumber','unified','creationDate','status'];
  const grid=document.getElementById('previewGrid');
  if(grid){
    grid.innerHTML=keys.map(k=>{
      let label=(typeof labels!=='undefined' && labels[k])?labels[k]:[k,k];
      let v=(k==='idNumber'?(d.membershipNumber||d.application||d.idNumber||d.subscriptionNumber||d.serial):(k==='service'?(d.requestType||d.service):d[k]))||'—';
      if(k==='creationDate')v=dateFmt(d.creationDate)+(d.creationTime?' - '+timeFmt(d.creationTime):'');
      if(k==='status')return `<div class="pv-item"><span class="pv-icon" aria-hidden="true">${pvIcons.check}</span><div class="pv-label" data-ar="${label[0]}" data-en="${label[1]}">${label[0]}</div><div class="pv-status"><span><i class="pv-dot"></i>${esc(v)}</span><span><i class="pv-dot"></i><em style="font-style:normal" data-ar="ساري" data-en="Valid">ساري</em></span></div></div>`;
      let iconMap={chamber:pvIcons.chamber,service:pvIcons.service,documentNumber:pvIcons.list,request:pvIcons.list,applicant:pvIcons.applicant,facility:pvIcons.facility,idNumber:pvIcons.list,unified:pvIcons.list,creationDate:pvIcons.calendar};
      return `<div class="pv-item"><span class="pv-icon" aria-hidden="true">${iconMap[k]||pvIcons.chamber}</span><div class="pv-label" data-ar="${label[0]}" data-en="${label[1]}">${label[0]}</div><div class="pv-value">${esc(v)}</div></div>`;
    }).join('');
  }
  // Bind the public verification navigation directly after every record render.
  // This also covers hosted/share views where a website builder may strip inline
  // onclick attributes or interfere with delegated document click handlers.
  ['officialLink','officialHeadingLink'].forEach(id => {
    const control = document.getElementById(id);
    if (control) {
      control.type = 'button';
      control.removeAttribute('href');
      control.onclick = function(event) {
        if (event) {
          event.preventDefault();
          event.stopPropagation();
        }
        window.openVerifySearch(event);
        return false;
      };
      control.setAttribute('aria-controls', 'verifySearchCard');
    }
  });

  // Share-link creation is optional; never let it block the verification display.
  try{
    const ownUrl=fbShareUrl(d);
    // Do not assign the share URL to verification navigation controls.
    // These controls must open the on-page verification form, not reload the share link.
  }catch(linkError){
    console.warn('Share URL could not be generated for this record:',linkError);
  }

  // Keep the whole verification page visible and show only the spinning
  // indicator centered just below the Tujar logo in the header.
  if(layout)layout.classList.remove('hidden');
  if(resultLoader){
    resultLoader.classList.remove('hidden');
    window.setTimeout(()=>{
      resultLoader.classList.add('hidden');
    },3000);
  }
}

// Permanent capture-phase handler for public/shared pages.
// It is installed as soon as this script loads, so it does not depend on
// clicking the editor's Preview button or on renderPreview() running first.
(function bindPublicVerificationButtons(){
  function findControl(event){
    const path = typeof event.composedPath === 'function' ? event.composedPath() : [];
    for (const node of path) {
      if (node && node.id && (node.id === 'officialLink' || node.id === 'officialHeadingLink')) return node;
    }
    const target = event.target;
    return target && target.closest ? target.closest('#officialLink, #officialHeadingLink') : null;
  }
  window.addEventListener('click', function(event){
    const control = findControl(event);
    if (!control) return;
    event.preventDefault();
    event.stopImmediatePropagation();
    if (typeof window.openVerifySearch === 'function') {
      window.openVerifySearch(event);
    } else {
      // Fallback if the main script is still initializing.
      const result = document.getElementById('verifyResultCard');
      const search = document.getElementById('verifySearchCard');
      if (result && search) {
        result.classList.add('hidden');
        search.classList.remove('hidden');
        const error = document.getElementById('verifySearchError');
        if (error) error.classList.remove('show');
        const input = document.getElementById('verifySearchInput');
        const member = document.getElementById('verifySearchMemberInput');
        if (input) { input.value = ''; input.focus(); }
        if (member) member.value = '';
      }
    }
  }, true);
})();

function runLoader(callback){
  const loader=document.getElementById('pageLoader');
  if(loader)loader.classList.remove('hidden','fade-out');
  window.setTimeout(()=>{
    try{callback();}
    catch(err){
      console.error('Could not display verification page:',err);
      const visitor=document.getElementById('visitor');
      const resultLoader=document.getElementById('resultLoader');
      if(visitor)visitor.classList.remove('hidden');
      if(resultLoader){resultLoader.classList.remove('hidden');resultLoader.textContent='Could not display verification record. Please refresh and try again.';}
    }finally{
      if(loader){loader.classList.add('fade-out');window.setTimeout(()=>loader.classList.add('hidden'),500);}
    }
  },1400);
}

function showPreview(){runLoader(()=>renderPreview(getData()))}
let visitorCurrentLang='ar';
function visitorLang(l){visitorCurrentLang=l;document.querySelectorAll('#visitor [data-ar]').forEach(e=>e.textContent=e.dataset[l]);document.getElementById('visitor').dir=l==='ar'?'rtl':'ltr';const lbl=document.getElementById('visitorLangLabel');if(lbl)lbl.textContent=l==='ar'?'English':'العربية'}
(function init(){
  todayDefaults();syncStatus();
  const params=new URLSearchParams(location.search);
  const queryDocumentNumber=params.get('documentNumber');
  const querySerialNumber=params.get('subscriptionNumber') || params.get('serialNumber');
  const queryRecordId=params.get('recordId') || '';
  const queryMembershipNumber=''; // Ignore the separate editor membership field; verification uses Subscription Number.
  const membershipInput=document.getElementById('verifySearchMemberInput');
  if(membershipInput) membershipInput.value=queryMembershipNumber || querySerialNumber || '';
  const hash=location.hash||"";
  if(queryDocumentNumber && querySerialNumber){
    // A public share URL must open directly in verification mode. Hide the
    // editor/search-entry screen immediately, while Firebase loads the record.
    const editor=document.getElementById("editor");
    const visitor=document.getElementById("visitor");
    const searchCard=document.getElementById("verifySearchCard");
    const resultCard=document.getElementById("verifyResultCard");
    const pageLoader=document.getElementById("pageLoader");
    if(editor) editor.classList.add("hidden");
    if(visitor) visitor.classList.remove("hidden");
    if(searchCard) searchCard.classList.add("hidden");
    if(resultCard) resultCard.classList.add("hidden");
    if(pageLoader) pageLoader.classList.remove("hidden","fade-out");

    const loadByPublicNumbers=async()=>{
      try{
        if(!queryRecordId) throw new Error("لا توجد بيانات");
        if(typeof window.fbGetSharedRecord!=="function") throw new Error("Firebase is not ready. Please refresh this page.");
        const record=await window.fbGetSharedRecord(queryRecordId);
        const norm=v=>String(v??'').trim();
        if(norm(record.documentNumber)!==norm(queryDocumentNumber) || ![record.subscriptionNumber,record.serial,record.serialNumber,record.application].some(v=>norm(v)===norm(querySerialNumber))) throw new Error("لا توجد بيانات");
        // The share URL carries the first-page subscription(رقم العضوية) value explicitly.
        // Prefer it for the Arabic membership display, while retaining the Firebase record.
        const membershipValue=String(queryMembershipNumber || record.membershipNumber || record.application || '').trim();
        if(membershipValue){record.membershipNumber=membershipValue;record.application=membershipValue;}
        runLoader(()=>renderPreview(record));
      }catch(err){
        console.error("Public verification lookup failed",err);
        const editor=document.getElementById("editor");
        const visitor=document.getElementById("visitor");
        const layout=document.getElementById("previewLayout");
        const resultLoader=document.getElementById("resultLoader");
        const pageLoader=document.getElementById("pageLoader");
        if(editor)editor.classList.add("hidden");
        if(visitor)visitor.classList.remove("hidden");
        if(layout)layout.classList.add("hidden");
        if(resultLoader){
          const missing=(err?.message==="لا توجد بيانات" || /not found in Firebase/i.test(err?.message||""));
          resultLoader.classList.remove("hidden");
          if(missing){
            resultLoader.classList.add("no-data-state");
            resultLoader.innerHTML='<span dir="rtl">لا توجد بيانات</span>';
            resultLoader.setAttribute("role","status");
            resultLoader.setAttribute("aria-live","polite");
          }else{
            resultLoader.classList.remove("no-data-state");
            resultLoader.textContent="تعذر تحميل بيانات الوثيقة. "+(err?.message||"Please check Firebase connection and Firestore read rules.");
          }
        }
        if(pageLoader)pageLoader.classList.add("hidden");
      }
    };
    if(typeof window.fbFindSharedByNumbers==="function") loadByPublicNumbers();
    else window.addEventListener("tujar-firebase-ready",loadByPublicNumbers,{once:true});
  }else if(hash.startsWith("#record=")){
    const editor=document.getElementById("editor");
    const visitor=document.getElementById("visitor");
    const searchCard=document.getElementById("verifySearchCard");
    const resultCard=document.getElementById("verifyResultCard");
    const pageLoader=document.getElementById("pageLoader");
    if(editor) editor.classList.add("hidden");
    if(visitor) visitor.classList.remove("hidden");
    if(searchCard) searchCard.classList.add("hidden");
    if(resultCard) resultCard.classList.add("hidden");
    if(pageLoader) pageLoader.classList.remove("hidden","fade-out");
    const recordId=decodeURIComponent(hash.slice(8));
    const loadFromFirebase=async()=>{
      try{
        if(typeof window.fbGetSharedRecord!=="function") throw new Error("Firebase is not ready. Please refresh this page.");
        const record=await window.fbGetSharedRecord(recordId);
        runLoader(()=>renderPreview(record));
      }catch(err){
        console.error("Firebase share record load failed",err);
        const resultLoader=document.getElementById("resultLoader");
        const layout=document.getElementById("previewLayout");
        if(layout) layout.classList.add("hidden");
        if(resultLoader){
          resultLoader.classList.remove("hidden");
          if(/not found in Firebase/i.test(err?.message||"")){
            resultLoader.classList.add("no-data-state");
            resultLoader.innerHTML='<span dir="rtl">لا توجد بيانات</span>';
            resultLoader.setAttribute("role","status");
            resultLoader.setAttribute("aria-live","polite");
          }else{
            resultLoader.classList.remove("no-data-state");
            resultLoader.textContent="تعذر تحميل بيانات الوثيقة. "+(err?.message||"تحقق من الاتصال وقواعد Firestore.");
          }
        }
        if(pageLoader) pageLoader.classList.add("hidden");
      }
    };
    if(typeof window.fbGetSharedRecord==="function") loadFromFirebase();
    else window.addEventListener("tujar-firebase-ready",loadFromFirebase,{once:true});
  }else if(hash.startsWith("#share=")){
    const editor=document.getElementById("editor");
    const visitor=document.getElementById("visitor");
    const searchCard=document.getElementById("verifySearchCard");
    const resultCard=document.getElementById("verifyResultCard");
    const pageLoader=document.getElementById("pageLoader");
    if(editor) editor.classList.add("hidden");
    if(visitor) visitor.classList.remove("hidden");
    if(searchCard) searchCard.classList.add("hidden");
    if(resultCard) resultCard.classList.add("hidden");
    if(pageLoader) pageLoader.classList.remove("hidden","fade-out");
    // Backward compatibility for older links that contain the record data in the URL.
    // Decode before clearing the hash; then remove #share= from the address bar
    // without reloading, so the private/incognito visitor sees a clean URL.
    try{
      const d=decodeData(hash.slice(7));
      try { history.replaceState(null, '', location.pathname + location.search); } catch (_) {}
      runLoader(()=>renderPreview(d));
    } catch(e) {
      console.error('Legacy share link could not be decoded:', e);
      const loader=document.getElementById('pageLoader');
      if(loader)loader.classList.add('hidden','fade-out');
      toastNotify("This share link is invalid or incomplete.");
    }
  }else{
    let list=JSON.parse(localStorage.getItem("tujarIndependentRecords")||"[]");
    document.getElementById("count").textContent=list.length;
  }
})();
</script>
<script>
function toggleDMControlPanel() {
    const panel = document.getElementById('dmControlPanel');
    if (!panel) {
        console.warn('Tujar control panel element #dmControlPanel was not found.');
        return;
    }
    const isHidden = getComputedStyle(panel).display === 'none';
    panel.style.display = isHidden ? 'block' : 'none';
}
</script>

<style>
/* Firebase file upload progress */
.df-progress{display:none;width:100%;margin-top:16px;padding:16px;border:1px solid #cbdcff;border-radius:18px;background:linear-gradient(135deg,#f5f9ff,#f0fff9);box-shadow:0 5px 18px #164b8c12}.df-progress.active{display:block}.df-progress-head{display:flex;justify-content:space-between;align-items:center;gap:10px;color:#123b75;font-size:14px;margin-bottom:11px}.df-progress-head span{font-weight:950;font-size:18px;color:#07845d;font-variant-numeric:tabular-nums}.df-progress-track{height:12px;border-radius:30px;background:#dce7f5;overflow:hidden;border:1px solid #c5d7ef}.df-progress-fill{height:100%;width:0%;border-radius:30px;background:linear-gradient(90deg,#1268ed,#10c98a);transition:width .18s ease}.df-progress-foot{display:flex;align-items:center;justify-content:space-between;gap:12px;margin-top:12px;color:#344b68;font-size:12px;font-weight:800}.df-square-loader{width:58px;height:58px;position:relative;display:grid;place-items:center;flex:none}.df-square-loader:before,.df-square-loader:after{content:"";position:absolute;inset:2px;border:3px solid #1768ed;border-radius:9px;animation:dfSpin 2.2s linear infinite}.df-square-loader:after{inset:10px;border-color:#10b981;border-radius:6px;animation:dfSpinReverse 1.6s linear infinite}.df-square-loader i{position:absolute;inset:18px;border:2px solid #1768ed;border-radius:4px;opacity:.65;animation:dfPulse 1s ease-in-out infinite alternate}.df-square-loader em{z-index:1;font-style:normal;font-size:15px;color:#087b5b}@keyframes dfSpin{to{transform:rotate(360deg)}}@keyframes dfSpinReverse{to{transform:rotate(-360deg)}}@keyframes dfPulse{from{transform:scale(.75);opacity:.35}to{transform:scale(1.12);opacity:1}}
.df-native-file{position:absolute!important;width:1px!important;height:1px!important;padding:0!important;margin:-1px!important;overflow:hidden!important;clip:rect(0,0,0,0)!important;white-space:nowrap!important;border:0!important}.df-upload-btn{display:inline-flex;align-items:center;justify-content:center;gap:8px;min-height:48px;padding:12px 22px;border:0;border-radius:14px;background:#079b70;color:#fff;font-weight:900;cursor:pointer;box-shadow:0 3px 8px #079b7030}.df-upload-btn:hover{background:#067e5b}.df-upload-btn:focus-visible{outline:3px solid #172b36;outline-offset:3px}.df-save-all{background:#0b3978;color:#fff;border:0;border-radius:30px;padding:13px 22px;font-weight:900;white-space:nowrap;cursor:pointer}.df-save-all:hover{background:#092b5c}#documentFilePage{position:fixed;inset:0;z-index:10000;overflow:auto;background:#f4f8fb;padding:0 22px 38px;color:#172b36}
#documentFilePage.hidden{display:none!important}
.df-top{max-width:1800px;margin:0 auto 28px;background:linear-gradient(105deg,#203d91,#141b3d 58%,#20194e);color:#fff;border-radius:0 0 26px 26px;padding:16px 24px;display:flex;align-items:center;gap:20px;box-shadow:0 4px 14px #172b3620}
.df-drive-icon{width:70px;height:70px;border-radius:22px;background:#ffffff18;border:1px solid #ffffff35;display:grid;place-items:center;font-size:32px;flex:none}
.df-top h1{font-size:21px;margin:0 0 2px;font-weight:900}.df-top p{margin:0;color:#b8c8e8;font-size:14px}.df-top .df-manage{margin-left:auto;background:#fff;color:#172b36;border-radius:30px;padding:13px 22px;font-weight:900;white-space:nowrap}
.df-grid{max-width:1800px;margin:auto;display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:34px;align-items:stretch}
.df-card{background:#fff;border:1px solid #e4e9ee;border-radius:27px;padding:30px;box-shadow:0 2px 7px #10182812;position:relative;overflow:hidden;min-width:0}
.df-card:before{content:'';position:absolute;left:0;right:0;top:0;height:12px;background:linear-gradient(90deg,#2877f5,#05c5df)}.df-card:nth-child(2):before{background:linear-gradient(90deg,#6357f6,#b43bf1)}.df-card:nth-child(3){border:2px solid #35c69c}.df-card:nth-child(3):before{background:linear-gradient(90deg,#08a77c,#13cbb0)}
.df-card-head{display:flex;justify-content:space-between;align-items:center;margin:10px 0 24px}.df-chip{border-radius:30px;padding:8px 17px;background:#edf4ff;color:#2456c8;font-size:14px;font-weight:900}.df-card:nth-child(2) .df-chip{background:#f0edff;color:#5139ce}.df-card:nth-child(3) .df-chip{background:#079b70;color:white}.df-count{color:#98a2b3;font-weight:800}
.df-card h2{font-size:23px;line-height:1.4;margin:0 0 10px;font-weight:900}.df-desc{color:#667085;line-height:1.8;min-height:70px;margin:0 0 26px;font-size:14px}.df-field{margin:18px 0}.df-field label{display:block;font-size:14px;font-weight:800;margin-bottom:8px;color:#344054}.df-field input[type=text],.df-field input[type=url]{width:100%;height:62px;border:1px solid #dfe4ea;border-radius:18px;padding:0 22px;background:#fbfcfd;font-size:17px;color:#172b36;outline:none}.df-field input:focus{border-color:#4675f4;box-shadow:0 0 0 3px #4675f41c}.df-modes{display:flex;gap:10px;flex-wrap:wrap}.df-mode{flex:1;min-width:100px;background:#f1f4f8;color:#526173;border-radius:17px;padding:13px 12px;font-weight:900;min-height:49px}.df-mode.active{background:#1d5cf0;color:#fff}.df-card:nth-child(2) .df-mode.active{background:#5238ef}.df-card:nth-child(3) .df-mode.active{background:#079b70}.df-link-row{display:flex;gap:10px;align-items:center}.df-link-row input{min-width:0;flex:1}.df-action{background:#1d5cf0;color:#fff;border-radius:17px;padding:0 18px;height:62px;font-weight:900;white-space:nowrap}.df-card:nth-child(2) .df-action{background:#5238ef}.df-card:nth-child(3) .df-action{background:#079b70}.df-open{height:62px;width:50px;border-radius:17px;background:#f1f4f8;color:#344054;font-size:20px}.df-help{font-size:12px;color:#98a2b3;margin-top:7px}.df-file-box{background:#edfcf6;border:1px solid #a9eed5;border-radius:24px;padding:22px;display:flex;align-items:center;gap:15px;flex-wrap:wrap}.df-file-icon{font-size:31px}.df-file-meta{flex:1;min-width:130px}.df-file-meta strong{display:block;font-size:14px;overflow-wrap:anywhere}.df-file-meta small{color:#087b5b;font-weight:800}.df-remove{background:transparent;color:#d11a50;font-weight:900}.df-toggle-row{display:flex;align-items:center;gap:12px;margin:22px 0;font-weight:800;color:#344054}.df-toggle-row input{width:22px;height:22px;accent-color:#1760ed}.df-back{max-width:1800px;margin:0 auto 16px}.df-back button{background:#17293b;color:#fff;border-radius:12px;padding:10px 17px;font-weight:800}.df-status{font-size:12px;color:#087b5b;margin-top:10px;font-weight:700}.df-bottom{max-width:1800px;margin:24px auto 0;color:#667085;font-size:12px}
@media(max-width:1150px){.df-grid{grid-template-columns:1fr 1fr;gap:18px}.df-card:last-child{grid-column:1/-1}}
@media(max-width:720px){#documentFilePage{padding:0 10px 24px}.df-top{padding:14px;border-radius:0 0 18px 18px;flex-wrap:wrap}.df-drive-icon{width:50px;height:50px;font-size:25px}.df-top h1{font-size:17px}.df-top .df-manage{margin-left:0;width:100%}.df-grid{grid-template-columns:1fr}.df-card:last-child{grid-column:auto}.df-card{padding:23px 18px}.df-card h2{font-size:20px}.df-desc{min-height:0}.df-link-row{flex-wrap:wrap}.df-link-row input{flex-basis:100%}}
</style>
<div id="documentFilePage" class="hidden" aria-label="Document and file settings">
  <div class="df-top">
    <div class="df-drive-icon">🔺</div>
    <div><h1>Cloudinary Cloud File Storage</h1><p>Manage the files and links assigned to your document buttons</p><p id="dfCurrentRecordLabel" style="color:#d7e5ff;font-weight:800;margin-top:5px">No saved verification record selected</p></div>
    <button class="df-manage" type="button" onclick="toastNotify('Cloudinary uploads use your existing Cloudinary account. Set the cloud name and unsigned upload preset in the Cloudinary settings in this HTML.')">🔺 &nbsp; Manage Cloudinary Files</button>
    <button class="df-save-all" type="button" onclick="dfSaveAllSettings()">✓ Save All Settings</button>
  </div>
  <div class="df-back"><button type="button" onclick="closeDocumentFilePage()">← Back to Document Manager</button></div>
  <div class="df-grid">
    <section class="df-card" data-df-card="1">
      <div class="df-card-head"><span class="df-chip">Button #1 - Top Bar</span><span class="df-count">1/3</span></div>
      <h2>«Back» Button (الرجوع)</h2><p class="df-desc">Displayed in the top title bar to go back or navigate to a custom URL/file.</p>
      <div class="df-field"><label>Button Label Text</label><input id="dfLabel1" type="text" value="العودة"></div>
      <div class="df-field"><label>Action Mode</label><div class="df-modes"><button type="button" class="df-mode active" data-mode="url" onclick="dfSetMode(1,'url',this)">🔗 Custom URL</button><button type="button" class="df-mode" data-mode="file" onclick="dfSetMode(1,'file',this)">▤ Attach File</button></div></div>
      <div class="df-field" id="dfUrlWrap1"><label>Paste URL Link</label><div class="df-link-row"><input id="dfUrl1" type="url" placeholder="https://example.com"><button class="df-action" type="button" onclick="dfSaveLink(1)">✓ Link</button><button class="df-open" type="button" onclick="dfOpenLink(1)">↗</button></div><div class="df-help">Enter any link to open when this button is clicked.</div></div>
      <div class="df-field hidden" id="dfFileWrap1"><label>Attach File</label><input type="file" id="dfFile1" class="df-native-file" onchange="dfAttachFile(1,this)" aria-label="Choose file for public button 1"><button type="button" class="df-upload-btn" onclick="document.getElementById('dfFile1').click()">⬆ Attach File</button><div class="df-progress" id="dfProgress1" aria-live="polite"><div class="df-progress-head"><strong>Upload file to Cloudinary</strong><span id="dfPercent1">0%</span></div><div class="df-progress-track"><div class="df-progress-fill" id="dfFill1"></div></div><div class="df-progress-foot"><span id="dfUploadText1">Waiting for file selection…</span><span class="df-square-loader"><i></i><b></b></span></div></div></div>
      <div class="df-file-box" style="margin-top:10px"><span class="df-file-icon">📄</span><div class="df-file-meta"><strong id="dfFileName1">No file attached</strong><small id="dfFileSize1">Choose a file above</small></div><button class="df-remove" type="button" onclick="dfRemoveFile(1)">Remove File</button></div>
      <label class="df-toggle-row"><input id="dfNewTab1" type="checkbox" checked=""> Open in new tab</label>
      <button class="df-action" type="button" onclick="dfTest(1)">Test Button 1</button><div class="df-status" id="dfStatus1"></div>
    </section>
    <section class="df-card" data-df-card="2">
      <div class="df-card-head"><span class="df-chip">Button #2 - Action Area</span><span class="df-count">2/3</span></div>
      <h2>«Verify Again» Button (إعادة التحقق)</h2><p class="df-desc">Right button below document card for re-verification, custom link, or file.</p>
      <div class="df-field"><label>Button Label Text</label><input id="dfLabel2" type="text" value="التحقق مرة أخرى"></div>
      <div class="df-field"><label>Action Mode</label><div class="df-modes"><button type="button" class="df-mode" data-mode="animation" onclick="dfSetMode(2,'animation',this)">Re-verify Animation</button><button type="button" class="df-mode active" data-mode="url" onclick="dfSetMode(2,'url',this)">🔗 Custom URL</button><button type="button" class="df-mode" data-mode="file" onclick="dfSetMode(2,'file',this)">▤ Attach File</button></div></div>
      <div class="df-field" id="dfUrlWrap2"><label>Paste URL Link</label><div class="df-link-row"><input id="dfUrl2" type="url" placeholder="https://example.com"><button class="df-action" type="button" onclick="dfSaveLink(2)">✓ Link</button><button class="df-open" type="button" onclick="dfOpenLink(2)">↗</button></div><div class="df-help">Enter any link to open when this button is clicked.</div></div>
      <div class="df-field hidden" id="dfFileWrap2"><label>Attach File</label><input type="file" id="dfFile2" class="df-native-file" onchange="dfAttachFile(2,this)" aria-label="Choose file for public button 2"><button type="button" class="df-upload-btn" onclick="document.getElementById('dfFile2').click()">⬆ Attach File</button><div class="df-progress" id="dfProgress2" aria-live="polite"><div class="df-progress-head"><strong>Upload file to Cloudinary</strong><span id="dfPercent2">0%</span></div><div class="df-progress-track"><div class="df-progress-fill" id="dfFill2"></div></div><div class="df-progress-foot"><span id="dfUploadText2">Waiting for file selection…</span><span class="df-square-loader"><i></i><b></b></span></div></div></div>
      <div class="df-file-box" style="margin-top:10px"><span class="df-file-icon">📄</span><div class="df-file-meta"><strong id="dfFileName2">No file attached</strong><small id="dfFileSize2">Choose a file above</small></div><button class="df-remove" type="button" onclick="dfRemoveFile(2)">Remove File</button></div>
      <label class="df-toggle-row"><input id="dfNewTab2" type="checkbox" checked=""> Open in new tab</label>
      <label class="df-toggle-row"><input id="dfAnimation2" type="checkbox" checked=""> Show loading animation before action</label>
      <button class="df-action" type="button" onclick="dfTest(2)">Test Button 2</button><div class="df-status" id="dfStatus2"></div>
    </section>
    <section class="df-card" data-df-card="3">
      <div class="df-card-head"><span class="df-chip">Button #3 - Certificate Download</span><span class="df-count">3/3</span></div>
      <h2>«Download» Button (تحميل)</h2><p class="df-desc">Primary button to download certificate/document or open download link.</p>
      <div class="df-field"><label>Button Label Text</label><input id="dfLabel3" type="text" value="تحميل"></div>
      <div class="df-field"><label>Action Mode</label><div class="df-modes"><button type="button" class="df-mode active" data-mode="file" onclick="dfSetMode(3,'file',this)">⇩ Attach File</button><button type="button" class="df-mode" data-mode="url" onclick="dfSetMode(3,'url',this)">🔗 Custom URL</button></div></div>
      <div class="df-field hidden" id="dfUrlWrap3"><label>Paste URL Link</label><div class="df-link-row"><input id="dfUrl3" type="url" placeholder="https://example.com"><button class="df-action" type="button" onclick="dfSaveLink(3)">✓ Link</button><button class="df-open" type="button" onclick="dfOpenLink(3)">↗</button></div></div>
      <div class="df-field" id="dfFileWrap3"><label>Attach File</label><input type="file" id="dfFile3" class="df-native-file" onchange="dfAttachFile(3,this)" aria-label="Choose file for public button 3"><button type="button" class="df-upload-btn" onclick="document.getElementById('dfFile3').click()">⬆ Attach File</button><div class="df-progress" id="dfProgress3" aria-live="polite"><div class="df-progress-head"><strong>Upload file to Cloudinary</strong><span id="dfPercent3">0%</span></div><div class="df-progress-track"><div class="df-progress-fill" id="dfFill3"></div></div><div class="df-progress-foot"><span id="dfUploadText3">Waiting for file selection…</span><span class="df-square-loader"><i></i><b></b></span></div></div></div>
      <div class="df-field"><label>File attached &amp; ready</label><div class="df-file-box"><span class="df-file-icon">📄</span><div class="df-file-meta"><strong id="dfFileName3">No file attached</strong><small id="dfFileSize3">Choose a file above</small></div><button class="df-remove" type="button" onclick="dfRemoveFile(3)">Remove File</button></div></div>
      <button class="df-action" type="button" onclick="dfTest(3)">Test Download</button><div class="df-status" id="dfStatus3"></div>
    </section>
  </div>
  <div class="df-bottom">Button settings are saved in this browser. Attached files are uploaded to your Cloudinary account. Firestore stores the public file URL for the verification page.</div>
</div>

<!-- Separate full-screen Firebase upload page -->
<div id="dfUploadPage" class="hidden" role="dialog" aria-modal="true" aria-label="Cloudinary file upload">
  <div class="df-upload-page-top"><strong>TUJAR · CLOUDINARY STORAGE</strong><div class="df-top-upload-live" aria-live="polite"><span class="df-square-loader df-square-loader-small"><i></i><b></b></span><span class="df-top-upload-label" id="dfTopUploadLabel">File syncing / uploading…</span><span class="df-top-upload-percent" id="dfTopUploadPercent">1%</span></div><button type="button" onclick="dfCloseUploadPage()">✕ Close</button></div>
  <main class="df-upload-stage">
    <div class="df-upload-card">
      
      <div class="df-orbit-loader" aria-label="Firebase upload animation"><span></span><i></i><b></b></div>
      <h1>Upload File to Cloudinary</h1>
      <p id="dfUploadFileName">Preparing selected file…</p>
      <div class="df-progress active" id="dfUploadProgress" aria-live="polite">
        <div class="df-progress-head"><strong>File syncing / uploading</strong><span id="dfUploadPercent">1%</span></div>
        <div class="df-progress-track"><div class="df-progress-fill" id="dfUploadFill" style="width:1%"></div></div>
        <div class="df-progress-foot"><span id="dfUploadMessage">Preparing file for Cloudinary upload…</span><span class="df-square-loader"><i></i><b></b></span></div>
      </div>
      <button type="button" class="df-upload-done hidden" id="dfUploadDone" onclick="dfCloseUploadPage()">✓ Back to Document &amp; File</button>
    </div>
  </main>
</div>
<style>
#dfUploadPage{position:fixed;inset:0;z-index:10050;background:linear-gradient(145deg,#eef4ff,#f5fffb);overflow:auto;color:#172b36}
#dfUploadPage.hidden{display:none!important}.df-upload-page-top{height:70px;padding:0 24px;display:flex;align-items:center;justify-content:space-between;background:#17293b;color:#0affc4;box-shadow:0 3px 15px #17293b30}.df-upload-page-top button{background:#29465c;color:white;padding:10px 17px;border-radius:10px;font-weight:800}.df-top-upload-live{display:flex;align-items:center;gap:11px;min-width:0;color:#fff;font-size:13px;font-weight:800}.df-top-upload-label{max-width:260px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}.df-top-upload-percent{font-size:16px;color:#0affc4;font-variant-numeric:tabular-nums;min-width:42px;text-align:right}.df-square-loader-small{width:34px;height:34px}.df-square-loader-small:before{inset:1px;border-width:2px;border-radius:6px}.df-square-loader-small:after{inset:7px;border-width:2px;border-radius:4px}.df-square-loader-small i{inset:12px;border-width:1px}.df-square-loader-small em{font-size:10px;color:#0affc4}.df-upload-stage{min-height:calc(100vh - 70px);display:grid;place-items:center;padding:24px}.df-upload-card{width:min(620px,100%);padding:36px 30px;text-align:center;background:#fff;border:1px solid #dce7f1;border-radius:28px;box-shadow:0 18px 60px #193b5c18}.df-upload-icon{width:74px;height:74px;margin:0 auto 15px;display:grid;place-items:center;border-radius:22px;background:#eaf4ff;color:#1768ed;font-size:36px}.df-orbit-loader{width:104px;height:104px;position:relative;margin:0 auto 18px;display:grid;place-items:center;border-radius:50%;background:radial-gradient(circle,#f7fbff 0 35%,transparent 36%)}.df-orbit-loader:before,.df-orbit-loader:after,.df-orbit-loader span{content:"";position:absolute;border-radius:50%;box-sizing:border-box;inset:3px;border:5px solid transparent;border-top-color:#1768ed;border-right-color:#1768ed;filter:drop-shadow(0 0 5px #1768ed88);animation:dfCircleSpin 1.6s linear infinite}.df-orbit-loader:after{inset:13px;border-top-color:#10b981;border-right-color:#10b981;border-bottom-color:#10b981;filter:drop-shadow(0 0 5px #10b98188);animation:dfCircleSpinReverse 1.25s linear infinite}.df-orbit-loader span{inset:25px;border-width:4px;border-color:transparent #ef3340 #ef3340 transparent;filter:drop-shadow(0 0 5px #ef334088);animation:dfCircleSpin 1s linear infinite}.df-orbit-loader em{display:none!important}@keyframes dfCircleSpin{to{transform:rotate(360deg)}}@keyframes dfCircleSpinReverse{to{transform:rotate(-360deg)}}
.df-upload-card h1{margin:0 0 8px;font-size:25px;color:#17293b}.df-upload-card>p{margin:0 0 25px;color:#667085;overflow-wrap:anywhere}.df-upload-card .df-progress{display:block;text-align:left;margin:0}.df-upload-card .df-progress-foot{min-height:58px}.df-upload-done{margin-top:22px;padding:13px 20px;border:0;border-radius:13px;background:#0b3978;color:white;font-weight:900;cursor:pointer}
@media(max-width:600px){.df-upload-card{padding:28px 17px}.df-upload-card h1{font-size:21px}.df-upload-page-top{padding:0 10px;gap:8px}.df-upload-page-top>strong{font-size:11px}.df-top-upload-live{gap:5px;font-size:10px}.df-top-upload-label{max-width:100px}.df-top-upload-percent{font-size:13px;min-width:32px}.df-square-loader-small{width:27px;height:27px}.df-upload-page-top button{padding:8px;font-size:11px}}
</style>
<script>
const dfState={1:{mode:'url',url:'',file:null},2:{mode:'url',url:'',file:null},3:{mode:'file',url:'',file:null}};
const DF_DB='tujarDocumentFileDB',DF_STORE='attachments',DF_SETTINGS='settings';
function dfDb(){return new Promise((resolve,reject)=>{const req=indexedDB.open(DF_DB,2);req.onupgradeneeded=()=>{const db=req.result;if(!db.objectStoreNames.contains(DF_STORE))db.createObjectStore(DF_STORE);if(!db.objectStoreNames.contains(DF_SETTINGS))db.createObjectStore(DF_SETTINGS)};req.onsuccess=()=>resolve(req.result);req.onerror=()=>reject(req.error);});}
async function dfPutFile(n,file){const db=await dfDb();return new Promise((resolve,reject)=>{const tx=db.transaction(DF_STORE,'readwrite');const record=file.blob?file:{blob:file,name:file.name,type:file.type,size:file.size,lastModified:file.lastModified};tx.objectStore(DF_STORE).put(record,String(n));tx.oncomplete=()=>{db.close();resolve();};tx.onerror=()=>{db.close();reject(tx.error);};});}
async function dfGetFile(n){const db=await dfDb();return new Promise((resolve,reject)=>{const tx=db.transaction(DF_STORE,'readonly');const r=tx.objectStore(DF_STORE).get(String(n));r.onsuccess=()=>{db.close();resolve(r.result||null);};r.onerror=()=>{db.close();reject(r.error);};});}
async function dfDeleteFile(n){const db=await dfDb();return new Promise((resolve,reject)=>{const tx=db.transaction(DF_STORE,'readwrite');tx.objectStore(DF_STORE).delete(String(n));tx.oncomplete=()=>{db.close();resolve();};tx.onerror=()=>{db.close();reject(tx.error);};});}
function openDocumentFilePage(){
  const page=document.getElementById('documentFilePage');
  if(!page){toastNotify('Document & File settings page was not found in this HTML.');return;}
  page.classList.remove('hidden');
  page.style.display='block';
  dfRefreshRecordAttachments();
  const recordLabel=document.getElementById('dfCurrentRecordLabel');
  if(recordLabel)recordLabel.textContent=dfActiveRecordId()?'Current record: '+(current.documentNumber||'')+' / '+(current.subscriptionNumber||current.serial||''):'No saved verification record selected';
  page.scrollIntoView({behavior:'smooth',block:'start'});
}
function closeDocumentFilePage(){
  const page=document.getElementById('documentFilePage');
  if(page){page.classList.add('hidden');page.style.display='';}
}
function dfSetMode(n,mode,btn){dfState[n].mode=mode;const card=document.querySelector('[data-df-card="'+n+'"]');card.querySelectorAll('.df-mode').forEach(b=>b.classList.toggle('active',b===btn));document.getElementById('dfUrlWrap'+n).classList.toggle('hidden',mode!=='url');document.getElementById('dfFileWrap'+n).classList.toggle('hidden',mode!=='file');if(n===2&&mode==='animation'){document.getElementById('dfUrlWrap2').classList.add('hidden');document.getElementById('dfFileWrap2').classList.add('hidden');}dfPersist();}
async function dfSaveAllSettings(){try{await dfPersist();[1,2,3].forEach(n=>{const st=document.getElementById('dfStatus'+n);if(st)st.textContent='✓ Settings saved successfully.';});toastNotify('Document & File settings saved. Cloudinary attachment URLs are stored in Firebase Firestore and can be opened by visitors on other devices.');}catch(e){console.error('Could not save Document & File settings',e);toastNotify('Could not save settings: '+(e&&e.message?e.message:'browser storage is unavailable')+'. Please allow site storage and try again.');}}
function dfCollectSettings(){
 const data={};
 for(let n=1;n<=3;n++){
  const url=document.getElementById('dfUrl'+n);
  const label=document.getElementById('dfLabel'+n);
  const newTab=document.getElementById('dfNewTab'+n);
  const animation=document.getElementById('dfAnimation2');
  data[n]={
   mode:dfState[n]?.mode||'url',
   url:url?url.value:'',
   label:label?label.value:'',
   // Button #3 has no new-tab checkbox in this layout.
   newTab:newTab?newTab.checked:false,
   animation:n===2&&animation?animation.checked:false
  };
 }
 return data;
}
async function dfPersist(){const data=dfCollectSettings();dfApplyPublicLabels();const db=await dfDb();return new Promise((resolve,reject)=>{const tx=db.transaction(DF_SETTINGS,'readwrite');tx.objectStore(DF_SETTINGS).put(data,'documentFileSettings');tx.oncomplete=()=>{db.close();resolve();};tx.onerror=()=>{const e=tx.error;db.close();reject(e);};tx.onabort=()=>{const e=tx.error;db.close();reject(e||new Error('Storage transaction aborted'));};});}
function dfApplyPublicLabels(){
 const a=document.getElementById('officialHeadingLink');
 const b=document.getElementById('officialLink');
 const c=document.getElementById('publicDownloadButton');
 const labels={
  1:(document.getElementById('dfLabel1')?.value||'').trim()||'العودة',
  2:(document.getElementById('dfLabel2')?.value||'').trim()||'التحقق مرة أخرى',
  3:(document.getElementById('dfLabel3')?.value||'').trim()||'تحميل'
 };
 // Update the actual controls on the visitor verification page immediately.
 if(a){const h=a.querySelector('h2');if(h){h.textContent=labels[1];h.dataset.ar=labels[1];h.dataset.en=labels[1];}}
 if(b){b.textContent=labels[2];b.dataset.ar=labels[2];b.dataset.en=labels[2];}
 if(c){c.textContent=labels[3];c.dataset.ar=labels[3];c.dataset.en=labels[3];}
 // Keep the attachment field captions synchronized with their public button names.
 [1,2,3].forEach(n=>{
  const lab=document.querySelector('#dfFileWrap'+n+' label');
  if(lab)lab.textContent='Attach file for verification button: '+labels[n];
 });
}
function dfSaveLink(n){const v=document.getElementById('dfUrl'+n).value.trim();try{const u=new URL(v);if(!['http:','https:'].includes(u.protocol))throw new Error();}catch(e){toastNotify('Please enter a valid URL starting with http:// or https://');return;}dfState[n].url=v;dfPersist();document.getElementById('dfStatus'+n).textContent='Link saved and connected to the public button.';}
function dfOpenLink(n){const v=document.getElementById('dfUrl'+n).value.trim()||dfState[n].url;if(!v){toastNotify('Enter a URL first, then click Link.');return;}window.open(v,document.getElementById('dfNewTab'+n).checked?'_blank':'_self','noopener');}
function dfCloseUploadPage(){document.getElementById('dfUploadPage').classList.add('hidden');}
// Use the existing Cloudinary account. Fill these two public settings only.
// Never place a Cloudinary API Secret in browser HTML.
const TUJAR_CLOUDINARY_CLOUD_NAME = "hhjlfkga";
const TUJAR_CLOUDINARY_UPLOAD_PRESET = "tujar_upload";
const TUJAR_CLOUDINARY_FOLDER = "tujar-verification";

async function dfLoadCloudSettings(){
  // Button labels and URL modes remain global settings. Uploaded files are NEVER
  // loaded from the global settings document; each file belongs to one Firebase record.
  try{
    const saved = await window.tujarGetCloudFileSettings?.();
    if(saved && typeof saved === 'object'){
      [1,2,3].forEach(n=>{
        const f=saved[String(n)];
        if(f && f.label) document.getElementById('dfLabel'+n).value=f.label;
      });
    }
  }catch(e){console.warn('Could not load Document & File labels',e);}
  dfRefreshRecordAttachments();
}
function dfActiveRecordId(){return String(current?._id || fbEditingId || '').trim();}
function dfRefreshRecordAttachments(){
  const attachments=current?.attachments||{};
  [1,2,3].forEach(n=>{
    const f=attachments[String(n)]||null;
    dfState[n].file=f;
    if(f) dfShowFile(n,f.name||'Attached file',f.size||0);
    else {dfShowFile(n,'No file attached',0);const size=document.getElementById('dfFileSize'+n);if(size)size.textContent='Choose a file above';}
  });
}
async function dfPersistCloudSettings(){
  const id=dfActiveRecordId();
  if(!id) throw new Error('Save or open a verification record before attaching a file.');
  const attachments={...(current?.attachments||{})};
  [1,2,3].forEach(n=>{if(dfState[n].file)attachments[String(n)]=dfState[n].file;else delete attachments[String(n)];});
  await setDoc(doc(fbDb,'verificationRecords',id),{attachments,updatedAt:serverTimestamp()},{merge:true});
  current={...(current||{}),_id:id,attachments};
}
async function dfAttachFile(n,input){
 const f=input.files&&input.files[0];if(!f)return;
 const recordId=dfActiveRecordId();
 if(!recordId){toastNotify('Please save the verification record first. Each attachment is saved separately for its own record.');input.value='';return;}
 const status=document.getElementById('dfStatus'+n);
 const page=document.getElementById('dfUploadPage'),pct=document.getElementById('dfUploadPercent'),fill=document.getElementById('dfUploadFill'),msg=document.getElementById('dfUploadMessage'),nameEl=document.getElementById('dfUploadFileName'),done=document.getElementById('dfUploadDone');
 const show=(p,t)=>{const v=Math.max(1,Math.min(100,Math.round(p)));if(pct)pct.textContent=v+'%';if(fill)fill.style.width=v+'%';if(msg)msg.textContent=t;const topPct=document.getElementById('dfTopUploadPercent'),topLabel=document.getElementById('dfTopUploadLabel');if(topPct)topPct.textContent=v+'%';if(topLabel)topLabel.textContent=t;};
 page.classList.remove('hidden');done.classList.add('hidden');nameEl.textContent='Selected file: '+f.name;
 try{
  if(!TUJAR_CLOUDINARY_CLOUD_NAME || TUJAR_CLOUDINARY_CLOUD_NAME==='PASTE_YOUR_CLOUD_NAME' ||
     !TUJAR_CLOUDINARY_UPLOAD_PRESET || TUJAR_CLOUDINARY_UPLOAD_PRESET==='PASTE_YOUR_UNSIGNED_UPLOAD_PRESET'){
    throw new Error('Add your Cloudinary Cloud Name and Unsigned Upload Preset in the HTML configuration first.');
  }
  if(!navigator.onLine)throw new Error('Internet connection is unavailable.');
  show(5,'Preparing file for Cloudinary upload…');
  const endpoint='https://api.cloudinary.com/v1_1/'+encodeURIComponent(TUJAR_CLOUDINARY_CLOUD_NAME)+'/auto/upload';
  const form=new FormData();
  form.append('file',f);
  form.append('upload_preset',TUJAR_CLOUDINARY_UPLOAD_PRESET);
  form.append('folder',TUJAR_CLOUDINARY_FOLDER+'/'+recordId+'/button-'+n);
  show(12,'Uploading file to your Cloudinary account…');
  const xhr=new XMLHttpRequest();
  const uploadPromise=new Promise((resolve,reject)=>{
    xhr.open('POST',endpoint,true);
    xhr.upload.onprogress=e=>{
      if(e.lengthComputable){
        const p=12+(e.loaded/e.total)*83;
        show(p,'Uploading file to Cloudinary…');
      }
    };
    xhr.onload=()=>{
      let data={};
      try{data=JSON.parse(xhr.responseText||'{}');}catch(e){}
      if(xhr.status>=200&&xhr.status<300&&data.secure_url)resolve(data);
      else reject(new Error(data.error?.message||('Cloudinary upload failed (HTTP '+xhr.status+'). Check cloud name and upload preset.')));
    };
    xhr.onerror=()=>reject(new Error('Network error during Cloudinary upload.'));
    xhr.onabort=()=>reject(new Error('Cloudinary upload was cancelled.'));
    xhr.send(form);
  });
  const uploaded=await uploadPromise;
  const fileInfo={
    name:f.name,
    type:f.type||uploaded.format||'application/octet-stream',
    size:f.size,
    downloadURL:uploaded.secure_url,
    publicId:uploaded.public_id,
    resourceType:uploaded.resource_type,
    format:uploaded.format||'',
    cloudinaryFolder:TUJAR_CLOUDINARY_FOLDER+'/'+recordId+'/button-'+n,
    verificationRecordId:recordId,
    uploadedAt:new Date().toISOString()
  };
  dfState[n].file=fileInfo;
  await dfPersistCloudSettings();
  show(100,'✓ File uploaded to Cloudinary and its URL saved in Firebase Firestore.');
  dfShowFile(n,f.name,f.size);
  if(status)status.textContent='✓ Cloudinary file saved and connected to the public button.';
  done.classList.remove('hidden');
 }catch(e){
  console.error('Cloudinary file upload failed',e);
  show(1,'Upload failed: '+(e.message||'Unknown error'));
  if(status)status.textContent='Cloudinary upload failed: '+(e.message||'Unknown error');
  done.textContent='← Back to Document & File';done.classList.remove('hidden');
  toastNotify('Could not upload this file to Cloudinary. '+(e.message||'Check your Cloudinary settings.'));
 }finally{input.value='';}
}
function dfShowFile(n,name,size){const nameEl=document.getElementById('dfFileName'+n),sizeEl=document.getElementById('dfFileSize'+n);if(nameEl)nameEl.textContent=name;if(sizeEl)sizeEl.textContent=(size/1024).toFixed(1)+' KB · Cloudinary upload complete';}
async function dfRemoveFile(n){
 if(!dfActiveRecordId()){toastNotify('Open a saved verification record before removing its attachment.');return;}
 dfState[n].file=null;
 try{await dfPersistCloudSettings();}catch(e){console.error('Could not update this record attachment',e);toastNotify('Could not remove this record’s attachment: '+(e.message||''));return;}
 const inp=document.getElementById('dfFile'+n);if(inp)inp.value='';dfShowFile(n,'No file attached',0);if(n===3)document.getElementById('dfFileSize3').textContent='Choose a file above';const st=document.getElementById('dfStatus'+n);if(st)st.textContent='Attachment removed from this verification record only.';
}
async function dfGetSavedBlob(n){const f=await dfGetFile(n);if(!f)return null;return {blob:f.blob,name:f.name,type:f.type};}
async function dfOpenSavedFile(n,download=false){
 try{
  const f=current?.attachments?.[String(n)]||null;
  if(!f?.downloadURL){toastNotify('No file is attached to this verification record yet.');return;}
  let url=f.downloadURL;
  // Cloudinary's fl_attachment delivery flag asks the browser to download the file.
  if(download && f.publicId && f.resourceType){
    const marker='/upload/';
    if(url.includes(marker) && !url.includes('/fl_attachment/'))
      url=url.replace(marker,marker+'fl_attachment/');
  }
  const a=document.createElement('a');
  a.href=url;
  a.target='_blank';
  a.rel='noopener';
  if(download)a.download=f.name||'verification-document';
  document.body.appendChild(a);a.click();a.remove();
 }catch(e){console.error('Could not open Cloudinary attachment',e);toastNotify('The attached file could not be opened. '+(e.message||''));}
}
function dfRunAnimation(){const l=document.getElementById('pageLoader');if(l){l.classList.remove('hidden','fade-out');setTimeout(()=>l.classList.add('fade-out'),1200);setTimeout(()=>l.classList.add('hidden'),1900);}setTimeout(()=>{if(typeof openVerifySearch==='function')openVerifySearch();},1300);}
async function dfTest(n){await runDocumentAction(n,true);}
// Load shared Cloudinary file URLs for visitors as well as the editor.
dfLoadCloudSettings();
window.runDocumentAction=async function(n,testOnly=false){
 // Button #1 (Back) and Button #2 (Re-verify) return to the verification-entry screen.
 // Button #3 (Download) must execute its configured action: download the attached
 // Cloudinary file when Action Mode is Attach File, or open the configured URL.
 if(n===1 || n===2){
   openVerifySearch();
   return false;
 }
 const s=dfState[n];
 if(s.mode==='animation'){dfRunAnimation();document.getElementById('dfStatus'+n).textContent='Re-verification animation previewed.';return;}
 if(s.mode==='url'){const v=document.getElementById('dfUrl'+n).value.trim()||s.url;if(!v){if(testOnly)toastNotify('Enter and save a custom URL first.');else toastNotify('This button has no URL configured yet. Open Menu → Document & File to set it.');return;}window.open(v,document.getElementById('dfNewTab'+n).checked?'_blank':'_self','noopener');return;}
 await dfOpenSavedFile(n,n===3);
}
async function dfClearAttachmentsOnReload(){
  // Files are stored on their matching Firestore verification record, not in IndexedDB.
  dfRefreshRecordAttachments();
}
(async function dfLoad(){
 try{
  const db=await dfDb();
  const d=await new Promise((resolve,reject)=>{const tx=db.transaction(DF_SETTINGS,'readonly');const req=tx.objectStore(DF_SETTINGS).get('documentFileSettings');req.onsuccess=()=>resolve(req.result||{});req.onerror=()=>reject(req.error);});
  db.close();
  for(let n=1;n<=3;n++)if(d[n]){
   // Restore each custom button label and URL after reload.
   if(typeof d[n].label==='string')document.getElementById('dfLabel'+n).value=d[n].label;
   if(d[n].url){document.getElementById('dfUrl'+n).value=d[n].url;dfState[n].url=d[n].url;}
   if(typeof d[n].newTab==='boolean')document.getElementById('dfNewTab'+n).checked=d[n].newTab;
   if(n===2&&typeof d[n].animation==='boolean')document.getElementById('dfAnimation2').checked=d[n].animation;
   if(d[n].mode){
    // Restore the saved mode without calling dfSetMode(), because dfSetMode()
    // writes settings and could overwrite the remaining labels during startup.
    dfState[n].mode=d[n].mode;
    const card=document.querySelector('[data-df-card="'+n+'"]');
    if(card){
     card.querySelectorAll('.df-mode').forEach(b=>b.classList.toggle('active',b.dataset.mode===d[n].mode));
     const urlWrap=document.getElementById('dfUrlWrap'+n);
     const fileWrap=document.getElementById('dfFileWrap'+n);
     if(urlWrap)urlWrap.classList.toggle('hidden',d[n].mode!=='url');
     if(fileWrap)fileWrap.classList.toggle('hidden',d[n].mode!=='file');
     if(n===2&&d[n].mode==='animation'){
      if(urlWrap)urlWrap.classList.add('hidden');
      if(fileWrap)fileWrap.classList.add('hidden');
     }
    }
   }
  }
 }catch(e){console.warn('Document file settings could not be loaded',e);}
 dfApplyPublicLabels();
 dfClearAttachmentsOnReload();
 [1,2,3].forEach(n=>{
  const labelInput=document.getElementById('dfLabel'+n);
  labelInput.addEventListener('input',dfApplyPublicLabels);
  // Save a changed label automatically when the user finishes editing it.
  labelInput.addEventListener('change',()=>dfPersist().catch(e=>console.error('Button label save failed',e)));
  labelInput.addEventListener('blur',()=>dfPersist().catch(e=>console.error('Button label save failed',e)));
  document.getElementById('dfUrl'+n).addEventListener('change',()=>dfPersist().catch(e=>console.error('URL save failed',e)));
  document.getElementById('dfNewTab'+n).addEventListener('change',()=>dfPersist().catch(e=>console.error('Tab setting save failed',e)));
 });
})();
</script>



<style>
@media(max-width:850px){.fb-window{width:96vw;height:82vh}.fb-head{min-height:auto}}
@media(max-width:520px){.fb-window{width:98vw;height:86vh}.fb-head{padding:10px}.fb-record-scroll{padding:10px}.fb-empty{padding:35px 10px}}
</style>
<style>
/* Firebase records modal: taller window, unchanged width, compact record cards */
@media (min-width:851px){#firebaseRecordsModal .fb-window{height:min(88vh,820px);width:min(1040px,94vw)}#firebaseRecordsModal .fb-record-grid{grid-template-columns:repeat(3,minmax(0,1fr))}}
@media (min-width:521px) and (max-width:850px){#firebaseRecordsModal .fb-record-grid{grid-template-columns:repeat(2,minmax(0,1fr))}}
@media (max-width:520px){#firebaseRecordsModal .fb-record-grid{grid-template-columns:1fr}}
</style>
