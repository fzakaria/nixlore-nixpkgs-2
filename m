From: "Peter Bittner" <peter@painless.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recordly: 1.4.0 -> 2.0.0
Date: Sun, 13 Dec 2026 01:10:14 +0000
Message-ID: <601624.patch.5baf092b3f34@nixpkgs.nixlore.dev>
In-Reply-To: <601624@nixpkgs.nixlore.dev>
References: <601624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601624/commits/5baf092b3f34362e5de81f360ba5572dae24fe4a
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/webadderallorg/Recordly/releases/tag/v2.0.0

Version 2.0 records the screen on Wayland through a new helper program,
which is now built alongside the app together with the media plugins it
records with. The app also has to find this helper, its other bundled
programs and its wallpapers outside its packed archive, which our way of
starting it hid from the app. The release's own packaging checks for the
FFmpeg and whisper.cpp copies it ships in its downloads, which we replace
with the nixpkgs versions, so that step is skipped. The build further
needs a writable copy of Electron and the C++ runtime for the new speech
recognition engine. The description now also explains how to get the
app back on GNOME, which hides its tray icon.
---
 pkgs/by-name/re/recordly/package.nix | 93 +++++++++++++++++++++++++---
 1 file changed, 84 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/re/recordly/package.nix b/pkgs/by-name/re/recordly/package.nix
index cc4a804a058b..65f5f84a5719 100644
--- a/pkgs/by-name/re/recordly/package.nix
+++ b/pkgs/by-name/re/recordly/package.nix
@@ -6,6 +6,7 @@
   electron,
   ffmpeg-headless,
   fetchFromGitHub,
+  gst_all_1,
   libx11,
   libxrandr,
   libxt,
@@ -13,30 +14,48 @@
   makeDesktopItem,
   makeWrapper,
   nix-update-script,
+  pipewire,
+  pkg-config,
+  rustPlatform,
+  stdenv,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "recordly";
-  version = "1.4.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "webadderallorg";
     repo = "Recordly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2vyaSpyfjQA8p9sfw5Gksj5jDTGKWu31FDLiPW9F+ow=";
+    hash = "sha256-vrZTXPjAd6eARos+0BzjCj8kOawNBqpVv6uQvrGCg24=";
   };
 
   __structuredAttrs = true;
 
-  npmDepsHash = "sha256-GvW+VOaRyWVd2MMu9VRVQIktswGgeFJFpQVM5U+2PCw=";
+  npmDepsHash = "sha256-DBas9AnGMF7hQFx7onahIfBxVg2W6DmyR7VzXsGf31M=";
 
-  # Running the asar through nixpkgs' electron leaves app.isPackaged false, so
-  # point the asset lookups at the wallpapers electron-builder places next to it.
+  # Running the asar through nixpkgs' electron leaves app.isPackaged false. Where
+  # that decides between the packaged and the source layout, check for the asar
+  # instead, so helpers run from app.asar.unpacked and wallpapers are found in
+  # the assets electron-builder places next to it.
   postPatch = ''
+    for file in electron/ipc/{paths/binaries,ffmpeg/binary,register/assets}.ts; do
+      substituteInPlace $file \
+        --replace-fail 'app.isPackaged' 'app.getAppPath().endsWith(".asar")'
+    done
     substituteInPlace electron/ipc/project/manager.ts \
       --replace-fail 'path.join(app.getAppPath(), "public")' \
                      'path.join(path.dirname(app.getAppPath()), "assets")'
-    substituteInPlace electron/ipc/register/assets.ts \
-      --replace-fail '!app.isPackaged' '!app.getAppPath().endsWith(".asar")'
+    # process.resourcesPath belongs to nixpkgs' electron, not to Recordly.
+    substituteInPlace electron/main.ts \
+      --replace-fail 'ensurePackagedRendererServer(RENDERER_DIST)' \
+                     'ensurePackagedRendererServer(RENDERER_DIST, path.join(path.dirname(app.getAppPath()), "assets"))'
+
+    # The pre-packaging hook vets and documents the FFmpeg and whisper.cpp
+    # builds Recordly bundles in its own releases. We bundle neither and put
+    # nixpkgs' ffmpeg on PATH, which the app prefers on Linux anyway.
+    substituteInPlace electron-builder.json5 \
+      --replace-fail '"beforePack": "./scripts/prepare-distribution-notices.mjs",' ""
   '';
 
   # uiohook-napi ships N-API prebuilts that autoPatchelfHook fixes up, and the
@@ -50,6 +69,8 @@ buildNpmPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    # for the sherpa-onnx speech recognition prebuilts
+    stdenv.cc.cc.lib
     libx11
     libxrandr
     libxt
@@ -66,9 +87,19 @@ buildNpmPackage (finalAttrs: {
     node scripts/normalize-electron-main-cjs.mjs
     node scripts/smoke-electron-main-cjs.mjs
 
+    # electron-builder flips the Electron fuses in place, so hand it a copy.
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    # The helper that records the screen through the desktop portal on Wayland.
+    install -Dm755 ${lib.getExe finalAttrs.passthru.portal-cursor} \
+      electron/native/bin/linux-${
+        if stdenv.hostPlatform.isAarch64 then "arm64" else "x64"
+      }/recordly-portal-cursor
+
     npm exec electron-builder -- \
       --dir \
-      -c.electronDist=${electron.dist} \
+      -c.electronDist=electron-dist \
       -c.electronVersion=${electron.version} \
       -c.npmRebuild=false
 
@@ -114,7 +145,46 @@ buildNpmPackage (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    portal-cursor = rustPlatform.buildRustPackage {
+      pname = "recordly-portal-cursor";
+      inherit (finalAttrs) version src;
+
+      sourceRoot = "${finalAttrs.src.name}/electron/native/portal-cursor";
+
+      cargoHash = "sha256-2UWsSdhs4aBvmC2AoF+sBNyShqF3fsL60h5YQfYANkw=";
+
+      nativeBuildInputs = [
+        makeWrapper
+        pkg-config
+        rustPlatform.bindgenHook
+      ];
+
+      buildInputs = [
+        gst_all_1.gstreamer
+        gst_all_1.gst-plugins-base
+        # encoders and muxers the recordings are written with
+        gst_all_1.gst-plugins-good
+        gst_all_1.gst-plugins-bad
+        gst_all_1.gst-plugins-ugly
+        pipewire
+      ];
+
+      postFixup = ''
+        wrapProgram $out/bin/recordly-portal-cursor \
+          --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+      '';
+
+      meta.mainProgram = "recordly-portal-cursor";
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "portal-cursor"
+      ];
+    };
+  };
 
   meta = {
     description = "Creator-focused screen recorder with auto-zoom, cursor effects, and backgrounds";
@@ -125,6 +195,11 @@ buildNpmPackage (finalAttrs: {
       Automatic captions are generated by whisper.cpp, which is not installed
       alongside Recordly. Install the whisper-cpp package to enable them, or
       point Recordly at a whisper-cli executable under Caption settings.
+
+      Hiding the recording controls leaves Recordly running in the system
+      tray, from where it is shown again or quit. GNOME displays tray icons
+      only with the AppIndicator extension (gnomeExtensions.appindicator);
+      without it, start Recordly again to bring the controls back.
     '';
     homepage = "https://recordly.dev";
     changelog = "https://github.com/webadderallorg/Recordly/releases/tag/${finalAttrs.src.tag}";
