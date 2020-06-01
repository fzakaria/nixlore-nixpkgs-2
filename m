From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runit: Add Darwin Compatibility
Date: Mon, 01 Jun 2020 22:04:50 +0000
Message-ID: <89330.c637146867@nixpkgs.nixlore.dev>
In-Reply-To: <89330@nixpkgs.nixlore.dev>
References: <89330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89330#issuecomment-637146867
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see other packages (screen) calling `inherit (darwin.apple_sdk.libs) utmp`

```diff
diff --git a/pkgs/tools/system/runit/default.nix b/pkgs/tools/system/runit/default.nix
index acca0acf3ef..0e7674906d7 100644
--- a/pkgs/tools/system/runit/default.nix
+++ b/pkgs/tools/system/runit/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, darwin
+{ stdenv, fetchurl, darwin, utmp
 
 # Build runit-init as a static binary
 , static ? false
@@ -8,6 +8,7 @@ stdenv.mkDerivation rec {
   pname = "runit";
   version = "2.1.2";
 
+
   src = fetchurl {
     url = "http://smarden.org/runit/${pname}-${version}.tar.gz";
     sha256 = "065s8w62r6chjjs6m9hapcagy33m75nlnxb69vg0f4ngn061dl3g";
@@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   buildInputs = stdenv.lib.optionals static [ stdenv.cc.libc stdenv.cc.libc.static ] ++
-    stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.libs.utmp;
+                stdenv.lib.optional stdenv.isDarwin utmp;
 
   postPatch = ''
     sed -i "s,\(#define RUNIT\) .*,\1 \"$out/bin/runit\"," src/runit.h
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfff8addf61..4ad68ebed2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26067,7 +26067,9 @@ in
 
   run-scaled = callPackage ../tools/X11/run-scaled { };
 
-  runit = callPackage ../tools/system/runit { };
+  runit = callPackage ../tools/system/runit {
+    inherit (darwin.apple_sdk.libs) utmp;
+  };
 
   refind = callPackage ../tools/bootloaders/refind { };
 
```

the same error though 🤔 

```
unpacking sources
unpacking source archive /nix/store/2bi81qrzy9xrr87r2bdfw0p6c6f3bk7s-runit-2.1.2.tar.gz
dyld: Library not loaded: @rpath/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/klnm6f690d1raflbpvcr4y8nrp2hzn3p-gettext-0.20.1/lib/libintl.8.dylib
  Reason: no suitable image found.  Did find:
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
/nix/store/yd7798v1xb0hf07jrs3y5ypjj37nnylg-stdenv-darwin/setup: line 840: 55647 Abort trap: 6           tar xf "$fn"
do not know how to unpack source archive /nix/store/2bi81qrzy9xrr87r2bdfw0p6c6f3bk7s-runit-2.1.2.tar.gz
builder for '/nix/store/p6qymqvf5r23s4ai0zny6illcrmvhgli-runit-2.1.2.drv' failed with exit code 1
error: build of '/nix/store/p6qymqvf5r23s4ai0zny6illcrmvhgli-runit-2.1.2.drv' failed
```
