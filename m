From: "James Earl Douglas" <james@earldouglas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Patch dependencies
Date: Tue, 10 Nov 2020 22:29:00 +0000
Message-ID: <103355.patch.6525d5ba7583@nixpkgs.nixlore.dev>
In-Reply-To: <103355@nixpkgs.nixlore.dev>
References: <103355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103355/commits/6525d5ba758383bb93f14bc836ef818fe1350699
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets us a little closer, but we're not correctly including/patching
dependencies:

```
java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons:
        no swt-pi4-gtk-4932r18 in java.library.path
        no swt-pi4-gtk in java.library.path
        Can't load library: /home/james/.swt/lib/linux/x86_64/libswt-pi4-gtk-4932r18.so
        Can't load library: /home/james/.swt/lib/linux/x86_64/libswt-pi4-gtk.so
```
---
 pkgs/tools/misc/archi/default.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
index 051661f96fef..fbfb48174c1a 100644
--- a/pkgs/tools/misc/archi/default.nix
+++ b/pkgs/tools/misc/archi/default.nix
@@ -1,4 +1,9 @@
-{ stdenv, fetchurl, fetchzip }:
+{ stdenv
+, fetchurl
+, fetchzip
+, autoPatchelfHook
+, libsecret
+}:
 
 stdenv.mkDerivation rec {
 
@@ -19,10 +24,24 @@ stdenv.mkDerivation rec {
     else
       throw "Unsupported system";
 
+  buildInputs = [
+    libsecret
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
   installPhase =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       ''
-        install -Dm755 Archi $out/bin/Archi
+        for i in configuration features p2 plugins Archi.ini Archi
+        do
+          mkdir -p $out/bin
+          cp -rf $i $out/bin/
+        done
+
+        install -D -m755 Archi $out/bin/Archi
         rm Archi
       ''
     else
