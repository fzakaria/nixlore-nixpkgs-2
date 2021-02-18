From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Thu, 18 Feb 2021 00:23:26 +0000
Message-ID: <113230.c780943355@nixpkgs.nixlore.dev>
In-Reply-To: <113230@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#issuecomment-780943355
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq does the following do the trick for you?

```diff
diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
index 9a0dc343546..169ba49c1f9 100644
--- a/pkgs/development/compilers/go/binary.nix
+++ b/pkgs/development/compilers/go/binary.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, version, hashes }:
+{ lib, stdenv, pkgsBuildHost, fetchurl, version, hashes }:
 let
   toGoKernel = platform:
     if platform.isDarwin then "darwin"
@@ -15,7 +15,7 @@ let

   toGoPlatform = platform: "${toGoKernel platform}-${toGoCPU platform}";

-  platform = toGoPlatform stdenv.hostPlatform;
+  platform = toGoPlatform stdenv.buildPlatform;
 in
 stdenv.mkDerivation rec {
   name = "go-${version}-${platform}-bootstrap";
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   };

   # We must preserve the signature on Darwin
-  dontStrip = stdenv.hostPlatform.isDarwin;
+  dontStrip = stdenv.isDarwin;

   installPhase = ''
     mkdir -p $out/share/go $out/bin
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     cp -r . $out/share/go
     ${lib.optionalString stdenv.isLinux (''
     patchelf \
-      --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      --set-interpreter $(cat ${pkgsBuildHost.stdenv.cc}/nix-support/dynamic-linker) \
       $out/bin/go
     '')}
   '' ;
```

I'm not a cross-compilation expert, but with this change builds seem to progress further for `nix-build docker-tools.nix`.

**Update:** it breaks further down the line.

Let me know if you have a more concrete solution in mind.
