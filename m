From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ix: resholve so we do not have to wrap
Date: Mon, 18 Jul 2022 04:40:16 +0000
Message-ID: <181900.patch.612aa6c2a960@nixpkgs.nixlore.dev>
In-Reply-To: <181900@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900/commits/612aa6c2a96017c7d62c8a78ca659fa27690b8ea
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ix/default.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/ix/default.nix b/pkgs/tools/misc/ix/default.nix
index 95b53c3b6ccd..5aba9536786a 100644
--- a/pkgs/tools/misc/ix/default.nix
+++ b/pkgs/tools/misc/ix/default.nix
@@ -1,26 +1,31 @@
-{ lib, stdenv, fetchurl, makeWrapper, curl }:
+{ lib, resholve, fetchurl, runtimeShell, curl }:
 
-stdenv.mkDerivation {
+resholve.mkDerivation {
   pname = "ix";
   version = "20190815";
 
   src = fetchurl {
     url = "http://ix.io/client";
-    sha256 =  "0xc2s4s1aq143zz8lgkq5k25dpf049dw253qxiav5k7d7qvzzy57";
+    hash = "sha256-p/j/Nz7tzLJV7HgUwVsiwN1WxCx4Por+HyRgFTTRgnU=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-
   dontUnpack = true;
 
   installPhase = ''
-    install -Dm +x $src $out/bin/ix
-  '';
+    runHook preInstall
+
+    install -Dm555 $src $out/bin/ix
 
-  postFixup = ''
-    wrapProgram $out/bin/ix --prefix PATH : "${lib.makeBinPath [ curl ]}"
+    runHook postInstall
   '';
 
+  solutions.default = {
+    scripts = [ "bin/ix" ];
+    interpreter = runtimeShell;
+    inputs = [ curl ];
+    keep."$echo" = true;
+  };
+
   meta = with lib; {
     homepage = "http://ix.io";
     description = "Command line pastebin";
