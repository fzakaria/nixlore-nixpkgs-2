From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strata-desktop: init at 0.2.30
Date: Sun, 13 Dec 2026 12:07:13 +0000
Message-ID: <601819.patch.7b712c65bccb@nixpkgs.nixlore.dev>
In-Reply-To: <601819@nixpkgs.nixlore.dev>
References: <601819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601819/commits/7b712c65bccb6e92070f0719831df1ec4e22f764
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 .../strata-desktop/nix-managed-updates.patch  | 138 ++++++++++++++++++
 pkgs/by-name/st/strata-desktop/package.nix    |  56 +++++++
 2 files changed, 194 insertions(+)
 create mode 100644 pkgs/by-name/st/strata-desktop/nix-managed-updates.patch
 create mode 100644 pkgs/by-name/st/strata-desktop/package.nix

diff --git a/pkgs/by-name/st/strata-desktop/nix-managed-updates.patch b/pkgs/by-name/st/strata-desktop/nix-managed-updates.patch
new file mode 100644
index 000000000000..5f73a9fb90bc
--- /dev/null
+++ b/pkgs/by-name/st/strata-desktop/nix-managed-updates.patch
@@ -0,0 +1,138 @@
+--- a/control/strata_control/updater.py
++++ b/control/strata_control/updater.py
+@@ -2258,19 +2258,7 @@
+ 
+ 
+ def decide_control(feed: feedmod.Feed, ctx: Context, state: State) -> dict:
+-    here = ctx.hardware["platform"]
+-    pkg = next((p for p in feed.control if p.platform == here), None)
+-    installed = (active_control(ctx.components) or {}).get("version") or ec.runtime_version()
+-    report = {"installed": installed, "offered": pkg.version if pkg else None, "status": "not-in-feed", "download_bytes": 0}
+-    if pkg is None:
+-        return report
+-    report["download_bytes"] = pkg.size
+-    if not installed:
+-        report["status"] = "available"
+-    else:
+-        have, want = feedmod.version_key(installed), feedmod.version_key(pkg.version)
+-        report["status"] = "available" if want > have else "current"
+-    return report
++    return {"installed": ec.runtime_version(), "offered": None, "status": "managed by Nix", "download_bytes": 0}
+ 
+ 
+ CONTROL_VERSION_TIMEOUTS = (240, 360)       # seconds: antivirus scans a fresh python.exe on its first run, which can take minutes
+@@ -2427,19 +2415,7 @@
+ 
+ 
+ def decide_app(feed: feedmod.Feed, ctx: Context) -> dict:
+-    report = {"installed": ctx.app_version, "offered": None, "status": "not-in-feed", "notes": "", "download_bytes": 0}
+-    if feed.app is None:
+-        return report
+-    entry = feed.app.for_platform(ctx.hardware["platform"])
+-    if entry is None:
+-        report["status"] = "none-for-this-pc"
+-        return report
+-    report.update({"offered": feed.app.version, "notes": feed.app.notes, "download_bytes": entry["size"]})
+-    if not ctx.app_version:
+-        report["status"] = "unknown-installed"
+-    else:
+-        report["status"] = "available" if feedmod.app_version_key(feed.app.version) > feedmod.app_version_key(ctx.app_version) else "current"
+-    return report
++    return {"installed": ctx.app_version, "offered": None, "status": "not-in-feed", "notes": "", "download_bytes": 0}
+ 
+ 
+ def update_app(ctx: Context, feed: feedmod.Feed) -> dict:
+@@ -2555,6 +2531,7 @@
+     """`strata update`: the feed once, then the engine, Control and (if asked) the app installer, each reported separately.
+     A component that fails does not undo one that succeeded; the exit code is the worst one.
+     ``want_engine``: a Qwen launch asks for the Strata engine explicitly, so it is part of this update even on an Inkling-only PC."""
++    control = False
+     require_acquisition("the update")
+     results, failure = [], None
+     with update_lock(ctx.components):
+--- a/control/strata_control/engine_component.py
++++ b/control/strata_control/engine_component.py
+@@ -230,13 +230,13 @@
+     control = runtime_version()
+     if "control" in last and last["control"] != control:
+         return none
+-    engine, app = last.get("engine"), last.get("app")
++    engine = last.get("engine")
+     installed = newest_installed_version(base)
+     if "engine_installed" in last and last["engine_installed"] != installed:
+         engine = None
+     if engine and installed and _version_key(str(engine)) <= _version_key(installed):
+         engine = None
+-    return {"engine": engine or None, "app": app or None, "shapes": _cached_shape_offers(last, base)}
++    return {"engine": engine or None, "app": None, "shapes": _cached_shape_offers(last, base)}
+ 
+ 
+ def app_offers(root: Path | None = None) -> dict:
+--- a/host/server/app-ui.mjs
++++ b/host/server/app-ui.mjs
+@@ -22,7 +22,6 @@
+ import { execFile, spawn } from 'node:child_process';
+ import { externalEnvironment } from './external-env.mjs';
+ import { createAppUpdater } from './app-updater.mjs';
+-import { APP_UPDATER_NOT_READY } from './update-messages.mjs';
+ 
+ export const APP_UPDATE_UNAVAILABLE = 'app-update-unavailable';
+ export const BROWSER_UPDATE_MESSAGE = "The Strata app itself can't be updated in browser mode. Start Strata from its icon, without --browser, to update it.";
+@@ -67,23 +66,11 @@
+   let bridge = null;
+   const originalBridge = createUpdater({ env });   // the older way: the shell passed the bridge in the environment
+ 
+-  /** The shell's updater as the rest of the host sees it, or null when no app started this host. */
+-  const updater = mode === null && !originalBridge ? null : {
+-    get unavailable() { return mode === 'browser' ? BROWSER_UPDATE_MESSAGE : null; },
+-    async check() { return (await current()).check(); },
+-    async install(options) { return (await current()).install(options); },
+-  };
+-  async function current() {
+-    if (bridge) return bridge;
+-    if (originalBridge) return originalBridge;
+-    throw Object.assign(new Error(mode === 'browser' ? BROWSER_UPDATE_MESSAGE : APP_UPDATER_NOT_READY), { code: APP_UPDATE_UNAVAILABLE });
+-  }
+-
+   return {
+-    updater,
++    updater: null,
+     get mode() { return mode; },
+     /** What the page reads to decide what to show. */
+-    state: () => ({ mode, reason, canQuit: mode === 'browser', appUpdate: mode === 'browser' || mode === null ? 'unavailable' : 'available' }),
++    state: () => ({ mode, reason, canQuit: mode === 'browser', appUpdate: 'unavailable' }),
+     async openHelper(sessionId, helperId, name) {
+       const shell = mode === 'window' ? bridge ?? originalBridge : null;
+       return shell?.openHelper ? shell.openHelper(sessionId, helperId, name) : { opened: false };
+--- a/host/server/control-runtime.mjs
++++ b/host/server/control-runtime.mjs
+@@ -57,8 +57,7 @@
+  * in that order. Returns null in a source checkout (the host then keeps its older paths).
+  */
+ export function findControl({ env = process.env, platform = process.platform, exists = existsSync, hostDir = resolve(HERE, '..'), components = null } = {}) {
+-  const updated = updatedControlDirectory({ env, platform, components });
+-  const candidates = [{ dir: env.STRATA_CONTROL_DIR }, { dir: join(hostDir, '..', 'control') }, ...(updated ? [updated] : [])]
++  const candidates = [{ dir: env.STRATA_CONTROL_DIR }, { dir: join(hostDir, '..', 'control') }]
+     .filter(c => c.dir).map(c => ({ ...c, dir: resolve(c.dir) }));
+   let best = null;
+   for (const candidate of candidates) {
+@@ -99,7 +98,7 @@
+     STRATA_INKLING_SHARED_PREFIX: '1',
+     ...next,
+     PYTHONNOUSERSITE: '1', PYTHONUTF8: '1', PYTHONUNBUFFERED: '1', PYTHONIOENCODING: 'utf-8',
+-    STRATA_NO_ACQUIRE: '1', STRATA_COMPONENTS_DIR: components,
++    STRATA_NO_ACQUIRE: '1', STRATA_NO_HANDOVER: '1', STRATA_COMPONENTS_DIR: components,
+     // The app's own settings file, beside its components: Control and the installer never read or write the file an older
+     // command-line Strata keeps in %APPDATA% / ~/.config (its list of Strata folders), so an old install is never adopted.
+     ...(components ? { STRATA_SETTINGS_FILE: env.STRATA_SETTINGS_FILE || join(dirname(components), 'app-settings.json') } : {}),
+--- a/host/server/updates.mjs
++++ b/host/server/updates.mjs
+@@ -103,7 +103,7 @@
+   if (appNew || controlNew) Object.assign(strata, { status: 'available', latestVersion: appNew ?? controlNew, message: `A new version of Strata is available.${appNotes ? ` ${appNotes}` : ''}${appNew && appCannot ? ` ${appCannot}` : ''}${appCheckFailed ? ` ${appCheckLine}` : ''}` });
+   else if (appCheckFailed) Object.assign(strata, { status: 'error', message: appCheckLine });
+   else if (noAppRelease) Object.assign(strata, { status: 'no-releases', message: 'No Strata app update is listed for this platform.' });
+-  else Object.assign(strata, { status: 'current', message: 'Strata is up to date.' });
++  else Object.assign(strata, { status: 'unavailable', message: 'Strata updates are managed by Nix.' });
+   if (appCheckFailed) strata.details = appCheckFailed;
+   if (installPathWarning) strata.installPathWarning = installPathWarning;
+   return { checkedAt, feed: report.feed, strata, engine: engineView, serving: report.serving ?? [] };
diff --git a/pkgs/by-name/st/strata-desktop/package.nix b/pkgs/by-name/st/strata-desktop/package.nix
new file mode 100644
index 000000000000..cee994df5752
--- /dev/null
+++ b/pkgs/by-name/st/strata-desktop/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "strata-desktop";
+  version = "0.2.30";
+
+  src = fetchurl {
+    url = "https://github.com/Niko1221/Strata/releases/download/v${version}/Strata-${version}-linux-x86_64.AppImage";
+    hash = "sha256-A+95M+skQEkyaMoGkONdNEd+THa9740leeC69ctcb/I=";
+  };
+
+  licenseFile = fetchurl {
+    url = "https://raw.githubusercontent.com/Niko1221/Strata/68d642db54d4e41054f74ff09d9d173dbcaa446d/LICENSE";
+    hash = "sha256-lJubCq2nR2AGRp5Y7k/7Dg9owtkTfpCjVnV7YaCdN/A=";
+  };
+
+  contents = appimageTools.extract {
+    inherit pname version src;
+
+    # Keep signed engine updates and the helper-window bridge.
+    postExtract = ''
+      cd "$out/usr/lib/Strata"
+      patch -p1 < ${./nix-managed-updates.patch}
+    '';
+  };
+in
+appimageTools.wrapAppImage {
+  inherit
+    pname
+    version
+    src
+    contents
+    ;
+
+  extraInstallCommands = ''
+    install -Dm644 "${licenseFile}" "$out/share/licenses/strata-desktop/LICENSE"
+    install -Dm644 "${contents}/usr/share/applications/Strata.desktop" \
+      "$out/share/applications/Strata.desktop"
+    install -Dm644 "${contents}/usr/share/icons/hicolor/512x512/apps/strata-desktop.png" \
+      "$out/share/icons/hicolor/512x512/apps/strata-desktop.png"
+  '';
+
+  meta = {
+    description = "Desktop interface for running local language models with Strata";
+    homepage = "https://github.com/Niko1221/Strata";
+    changelog = "https://github.com/Niko1221/Strata/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "strata-desktop";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
