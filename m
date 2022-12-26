From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] electrum-ltc: remove passthru.updateScript
Date: Mon, 26 Dec 2022 14:15:38 +0000
Message-ID: <207834.patch.4d7160e615dc@nixpkgs.nixlore.dev>
In-Reply-To: <207834@nixpkgs.nixlore.dev>
References: <207834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207834/commits/4d7160e615dce09555fa578bddc49710a5766ccc
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(which is meant to be used by electrum, not electrum-ltc)
---
 pkgs/applications/misc/electrum/ltc.nix | 26 +------------------------
 1 file changed, 1 insertion(+), 25 deletions(-)

diff --git a/pkgs/applications/misc/electrum/ltc.nix b/pkgs/applications/misc/electrum/ltc.nix
index c9332be23094..5029581ac85d 100644
--- a/pkgs/applications/misc/electrum/ltc.nix
+++ b/pkgs/applications/misc/electrum/ltc.nix
@@ -7,16 +7,6 @@
 , zbar
 , secp256k1
 , enableQt ? true
-# for updater.nix
-, writeScript
-, common-updater-scripts
-, bash
-, coreutils
-, curl
-, gnugrep
-, gnupg
-, gnused
-, nix
 }:
 
 let
@@ -29,6 +19,7 @@ let
 
   libzbar_name =
     if stdenv.isLinux then "libzbar.so.0"
+    else if stdenv.isDarwin then "libzbar.0.dylib"
     else "libzbar${stdenv.hostPlatform.extensions.sharedLibrary}";
 
   # Not provided in official source releases, which are what upstream signs.
@@ -131,21 +122,6 @@ python3.pkgs.buildPythonApplication {
     $out/bin/electrum-ltc help >/dev/null
   '';
 
-  passthru.updateScript = import ./update.nix {
-    inherit lib;
-    inherit
-      writeScript
-      common-updater-scripts
-      bash
-      coreutils
-      curl
-      gnupg
-      gnugrep
-      gnused
-      nix
-    ;
-  };
-
   meta = with lib; {
     description = "Lightweight Litecoin Client";
     longDescription = ''
