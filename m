From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toybox: Add option to enable shell support
Date: Mon, 23 Nov 2020 15:23:46 +0000
Message-ID: <104673.patch.6051055dfefc@nixpkgs.nixlore.dev>
In-Reply-To: <104673@nixpkgs.nixlore.dev>
References: <104673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104673/commits/6051055dfefc80141522714adbca2f880c29fad6
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/toybox/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
index 23fdc2f7135c..a201c0c3315b 100644
--- a/pkgs/tools/misc/toybox/default.nix
+++ b/pkgs/tools/misc/toybox/default.nix
@@ -2,6 +2,7 @@
   stdenv, lib, fetchFromGitHub, which,
   enableStatic ? false,
   enableMinimal ? false,
+  enableShell ? false,
   extraConfig ? ""
 }:
 
@@ -36,7 +37,11 @@ stdenv.mkDerivation rec {
           "defconfig"
     }
 
-    cat $extraConfigPath .config > .config-
+    ${lib.optionalString enableShell ''
+      echo "CONFIG_SH=y" >> .config-
+    ''}
+    cat $extraConfigPath .config >> .config-
+
     mv .config- .config
 
     make oldconfig
@@ -55,6 +60,10 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = "-Wno-error";
 
+  passthru = lib.mkIf enableShell ({
+    shellPath = "/bin/bash";
+  });
+
   meta = with stdenv.lib; {
     description = "Lightweight implementation of some Unix command line utilities";
     homepage = "https://landley.net/toybox/";
