From: "Amanda Cameron" <amandagcameron+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Incorperate PR comments
Date: Tue, 11 Oct 2022 12:32:54 +0000
Message-ID: <195521.patch.efd67692749b@nixpkgs.nixlore.dev>
In-Reply-To: <195521@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521/commits/efd67692749bfcdd59917788654be4742ce98cc8
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 9 +--------
 pkgs/games/steam/fhsenv.nix      | 9 +++++++++
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 28b4219db126..547be24cead2 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -6,14 +6,7 @@ let
   cfg = config.programs.steam;
 
   steam = pkgs.steam.override {
-    extraPkgs = pkgs: [
-      (pkgs.runCommand "share-fonts" { preferLocalBuild = true; } ''
-        mkdir -p "$out/share/fonts"
-        font_regexp='.*\.\(ttf\|ttc\|otf\|pcf\|pfa\|pfb\|bdf\)\(\.gz\)?'
-        find ${toString config.fonts.fonts} -regex "$font_regexp" \
-          -exec ln -sf -t "$out/share/fonts" '{}' \;
-      '')
-    ];
+    extraFonts = _: config.fonts.fonts;
     extraLibraries = pkgs: with config.hardware.opengl;
       if pkgs.hostPlatform.is64bit
       then [ package ] ++ extraPackages
diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index ea9db37cbddf..6e2e4b0a88fc 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -2,6 +2,7 @@
 , steam-runtime-wrapped, steam-runtime-wrapped-i686 ? null
 , extraPkgs ? pkgs: [ ] # extra packages to add to targetPkgs
 , extraLibraries ? pkgs: [ ] # extra packages to add to multiPkgs
+, extraFonts ? pkgs: [ ] # Extra fonts to include in the fhs
 , extraProfile ? "" # string to append to profile
 , extraArgs ? "" # arguments to always pass to steam
 , runtimeOnly ? false
@@ -42,6 +43,13 @@ let
       ++ lib.optional withPrimus primus
       ++ extraPkgs pkgs;
 
+  fontsPkg = (pkgs.runCommand "share-fonts" { preferLocalBuild = true; } ''
+    mkdir -p "$out/share/fonts"
+    font_regexp='.*\.\(ttf\|ttc\|otf\|pcf\|pfa\|pfb\|bdf\)\(\.gz\)?'
+    find ${toString (extraFonts pkgs)} -regex "$font_regexp" \
+      -exec ln -sf -t "$out/share/fonts" '{}' \;
+  '');
+
   ldPath = lib.optionals stdenv.is64bit [ "/lib64" ]
   ++ [ "/lib32" ]
   ++ map (x: "/steamrt/${steam-runtime-wrapped.arch}/" + x) steam-runtime-wrapped.libs
@@ -81,6 +89,7 @@ in buildFHSUserEnv rec {
     libGL
     libva
     pipewire.lib
+    fontsPkg
 
     # steamwebhelper
     harfbuzz
