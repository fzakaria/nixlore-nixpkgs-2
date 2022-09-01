From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mepo: add gpsdSupport
Date: Thu, 01 Sep 2022 20:20:39 +0000
Message-ID: <189344.patch.e39a8858d40e@nixpkgs.nixlore.dev>
In-Reply-To: <189344@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344/commits/e39a8858d40eb7c6a1028edd673042288395e521
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mepo/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
index 5c1745a69c18..3edf5596eb87 100644
--- a/pkgs/applications/misc/mepo/default.nix
+++ b/pkgs/applications/misc/mepo/default.nix
@@ -16,6 +16,8 @@
 , xdotool
 , bemenu
 , withX11 ? false
+
+, gpsdSupport ? true , gpsd
 }:
 
 let
@@ -35,7 +37,14 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [
     curl SDL2 SDL2_gfx SDL2_image SDL2_ttf inconsolata-nerdfont jq ncurses
-  ] ++ menuInputs;
+  ] ++ menuInputs
+    ++ lib.optional gpsdSupport gpsd;
+
+  postPatch = lib.optionalString gpsdSupport ''
+    substituteInPlace \
+      scripts/mepo_ui_menu_user_pin_updater.sh \
+      --replace gpspipe ${gpsd}/bin/gpspipe
+  '';
 
   preBuild = ''
     export HOME=$TMPDIR
