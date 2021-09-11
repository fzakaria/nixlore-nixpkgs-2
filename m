From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa doesn't cross-compile anymore
Date: Sat, 11 Sep 2021 09:32:19 +0000
Message-ID: <136926.c917375638@nixpkgs.nixlore.dev>
In-Reply-To: <136926@nixpkgs.nixlore.dev>
References: <136926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136926#issuecomment-917375638
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to make some progress with the following patch, which solves
the problem in a way that doesn't require changing the cross file in
every Meson-using package.

There are still a couple of problems with it though.  It gets a bit
further, and then fails with

    meson.build:1643:6: ERROR: Problem encountered: The Nouveau driver requires rtti. You either need to turn off nouveau or use an LLVM built with LLVM_ENABLE_RTTI.

But our LLVM is built with LLVM_ENABLE_RTTI.  llvm-config-native --has-rtti
does indeed print "NO".  So probably something else needs to be fixed in
LLVM?

The other problem is that llvmPackages in the mesa derivation refers to
the llvmPackages_12 that's manually passed in by all-packages.nix.  So
if I were to refer to pkgsHostHost.libllvm.llvm in nativeBuildInputs,
I'd get the default version of LLVM, instead of the version being used
in the rest of the derivation.  But if I were to just use llvmPackages
like in this patch, cross-compilation will break as soon as that
override is removed, because then splicing will come into play.  I'm not
sure if we have an idiom for dealing with that?  (cc @Ericson2314
@sternenseemann I guess)

diff --git i/pkgs/development/libraries/mesa/default.nix w/pkgs/development/libraries/mesa/default.nix
index 876a3c015a0..e069c3786e0 100644
--- i/pkgs/development/libraries/mesa/default.nix
+++ w/pkgs/development/libraries/mesa/default.nix
@@ -142,6 +142,7 @@ self = stdenv.mkDerivation {
     meson pkg-config ninja
     intltool bison flex file
     python3Packages.python python3Packages.Mako
+    (lib.getDev llvmPackages.libllvm)
   ] ++ lib.optionals (elem "wayland" eglPlatforms) [
     wayland-scanner
   ];
diff --git i/pkgs/stdenv/generic/make-derivation.nix w/pkgs/stdenv/generic/make-derivation.nix
index 56cfa0c503f..8fa30637049 100644
--- i/pkgs/stdenv/generic/make-derivation.nix
+++ w/pkgs/stdenv/generic/make-derivation.nix
@@ -305,6 +305,9 @@ else let
           cpu_family = '${cpuFamily stdenv.targetPlatform}'
           cpu = '${stdenv.targetPlatform.parsed.cpu.name}'
           endian = ${if stdenv.targetPlatform.isLittleEndian then "'little'" else "'big'"}
+
+          [binaries]
+          llvm-config = 'llvm-config-native'
         '';
       in [ "--cross-file=${crossFile}" ] ++ mesonFlags;
     } // lib.optionalAttrs (attrs.enableParallelBuilding or false) {
