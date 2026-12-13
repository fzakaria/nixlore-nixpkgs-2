From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] irori{,-unwrapped}: add irori-session
Date: Sun, 13 Dec 2026 04:44:32 +0000
Message-ID: <601674.patch.854117f9a975@nixpkgs.nixlore.dev>
In-Reply-To: <601674@nixpkgs.nixlore.dev>
References: <601674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601674/commits/854117f9a97546df81c3540fd035020935a70be8
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 16 ++++++++++++++--
 pkgs/by-name/ir/irori/package.nix           | 12 +++++++++++-
 2 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index 2590b4409847..cb261851c2a9 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -109,6 +109,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     install -Dm644 packaging/irori.desktop -t $out/share/applications
+    install -Dm644 packaging/session/irori-session.desktop -t $out/share/wayland-sessions
+    substituteInPlace $out/share/wayland-sessions/irori-session.desktop \
+      --replace-fail "Exec=irori-session" "Exec=$out/bin/irori-session"
     install -Dm644 packaging/irori.svg -t $out/share/icons/hicolor/scalable/apps
     install -Dm644 packaging/irori-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps
     install -Dm644 packaging/linux/app.irori.Irori.metainfo.xml -t $out/share/metainfo
@@ -157,17 +160,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
           ]
         )
       }
+    wrapProgram $out/bin/irori-session --set-default IRORI_BIN $out/bin/irori
     ${lib.optionalString withWebLogin "wrapGApp $out/bin/irori-sign-in"}
   '';
 
-  cargoBuildFlags = [ "--package=irori" ] ++ lib.optionals withWebLogin [ "--package=irori-sign-in" ];
+  cargoBuildFlags = [
+    "--package=irori"
+    "--package=irori-session"
+  ]
+  ++ lib.optionals withWebLogin [ "--package=irori-sign-in" ];
+
   cargoTestFlags = [ "--workspace" ] ++ lib.optionals (!withWebLogin) [ "--exclude=irori-sign-in" ];
 
   checkType = "ci";
   dontUseCargoParallelTests = true;
   dontWrapGApps = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    providedSessions = [ "irori-session" ];
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Native game launcher for Epic, GOG, Amazon, itch.io, Steam and emulators";
diff --git a/pkgs/by-name/ir/irori/package.nix b/pkgs/by-name/ir/irori/package.nix
index 2d6a15dea927..032ddd60f895 100644
--- a/pkgs/by-name/ir/irori/package.nix
+++ b/pkgs/by-name/ir/irori/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   irori-unwrapped,
+  makeBinaryWrapper,
   steam,
   extraEnv ? { },
   extraLibraries ? pkgs: [ ],
@@ -20,8 +21,15 @@ steam.buildRuntimeEnv {
   }
   // extraEnv;
 
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
   extraInstallCommands = ''
-    ln -s ${irori-unwrapped}/share $out/share
+    mkdir -p $out/share/wayland-sessions
+    ln -s ${irori-unwrapped}/share/{applications,icons,metainfo} $out/share
+    makeWrapper ${irori-unwrapped}/bin/irori-session $out/bin/irori-session \
+      --set IRORI_BIN $out/bin/irori
+    substitute {${irori-unwrapped},$out}/share/wayland-sessions/irori-session.desktop \
+      --replace-fail ${irori-unwrapped} $out
   '';
 
   extraLibraries =
@@ -62,6 +70,8 @@ steam.buildRuntimeEnv {
   privateTmp = false;
   runScript = lib.getExe irori-unwrapped;
 
+  passthru = { inherit (irori-unwrapped) providedSessions; };
+
   meta = irori-unwrapped.meta // {
     platforms = [ "x86_64-linux" ];
   };
