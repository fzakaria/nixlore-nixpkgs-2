From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.inline-c-cpp: Patch to build with llvm
Date: Sun, 22 Nov 2020 22:50:07 +0000
Message-ID: <104640.patch.647eb75a5b51@nixpkgs.nixlore.dev>
In-Reply-To: <104640@nixpkgs.nixlore.dev>
References: <104640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104640/commits/647eb75a5b5116f306665debb6ff6ac84f5321ac
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  5 +-
 ...-c-cpp-hercules-ci-unhack-cc-options.patch | 65 +++++++++++++++++++
 2 files changed, 67 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/inline-c-cpp-hercules-ci-unhack-cc-options.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index aa1d0be1bb3b..8b4e78c9475b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -173,9 +173,8 @@ self: super: {
     else addExtraLibrary super.double-conversion pkgs.libcxx;
 
   inline-c-cpp = overrideCabal super.inline-c-cpp (drv: {
-    postPatch = (drv.postPatch or "") + ''
-      substituteInPlace inline-c-cpp.cabal --replace "-optc-std=c++11" ""
-    '';
+    # See https://github.com/fpco/inline-c/pull/120
+    patches = [ ./patches/inline-c-cpp-hercules-ci-unhack-cc-options.patch  ];
   });
 
   inline-java = addBuildDepend super.inline-java pkgs.jdk;
diff --git a/pkgs/development/haskell-modules/patches/inline-c-cpp-hercules-ci-unhack-cc-options.patch b/pkgs/development/haskell-modules/patches/inline-c-cpp-hercules-ci-unhack-cc-options.patch
new file mode 100644
index 000000000000..b8c03318126e
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/inline-c-cpp-hercules-ci-unhack-cc-options.patch
@@ -0,0 +1,65 @@
+commit 28ede03f28b1f1a5cc555b29709751ed64d01e0b
+Author: Robert Hensing <robert@roberthensing.nl>
+Date:   Sun Nov 22 10:25:24 2020 -0500
+
+    inline-c-cpp: Use Cabal 2.2 cxx-* options instead of c=clang++ hack
+
+diff --git a/inline-c-cpp/inline-c-cpp.cabal b/inline-c-cpp/inline-c-cpp.cabal
+index c45ce3a..a9ba3dd 100644
+--- a/inline-c-cpp.cabal
++++ b/inline-c-cpp.cabal
+@@ -1,3 +1,4 @@
++cabal-version:       2.2
+ name:                inline-c-cpp
+ version:             0.4.0.2
+ synopsis:            Lets you embed C++ code into Haskell.
+@@ -11,7 +12,6 @@ copyright:           (c) 2015-2016 FP Complete Corporation, (c) 2017-2019 France
+ category:            FFI
+ tested-with:         GHC == 8.2.2, GHC == 8.4.4, GHC == 8.6.5, GHC == 8.8.4, GHC == 8.10.2
+ build-type:          Simple
+-cabal-version:       >=1.10
+ extra-source-files:  test/*.h
+ 
+ source-repository head
+@@ -32,16 +32,19 @@ library
+                      , containers
+   hs-source-dirs:      src
+   default-language:    Haskell2010
+-  ghc-options:         -Wall -optc-xc++ -optc-std=c++11
++  ghc-options:         -Wall
+   include-dirs:        include
+   install-includes:    HaskellException.hxx HaskellStablePtr.hxx
+   extra-libraries:     stdc++
+-  c-sources:           cxx-src/HaskellException.cxx cxx-src/HaskellStablePtr.cxx
+-  cc-options:          -Wall -std=c++11
++  cxx-sources:         cxx-src/HaskellException.cxx cxx-src/HaskellStablePtr.cxx
++  -- cxx-options is for .cxx _file_ compilation whereas -optcxx is
++  -- for TemplateHaskell, so we duplicate the options
++  cxx-options:         -Wall -std=c++11
++  ghc-options:         -optcxx=-Wall
++                       -optcxx=-std=c++11
+   if os(darwin)
+     -- avoid https://gitlab.haskell.org/ghc/ghc/issues/11829
+     ld-options:        -Wl,-keep_dwarf_unwind
+-    ghc-options:       -pgmc=clang++
+ 
+ test-suite tests
+   type:                exitcode-stdio-1.0
+@@ -57,11 +60,12 @@ test-suite tests
+                      , template-haskell
+                      , vector
+   default-language:    Haskell2010
+-  ghc-options:
+-    -optc-std=c++11
+-  if os(darwin)
+-    ghc-options: -pgmc=clang++
++  -- cxx-options is for .cxx _file_ compilation whereas -optcxx is
++  -- for TemplateHaskell, so we duplicate the options
++  cxx-options:         -Wall -Werror -std=c++11
++  ghc-options:         -optcxx=-Wall
++                       -optcxx=-Werror
++                       -optcxx=-std=c++11
+   extra-libraries:     stdc++
+-  cc-options:          -Wall -Werror -optc-xc++ -std=c++11
+   if os(darwin)
+     ld-options: -Wl,-keep_dwarf_unwind
