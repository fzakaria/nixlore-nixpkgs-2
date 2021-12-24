From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.inline-c-cpp: Fix tests on darwin
Date: Fri, 24 Dec 2021 20:22:26 +0000
Message-ID: <152037.patch.572d15947fa6@nixpkgs.nixlore.dev>
In-Reply-To: <152037@nixpkgs.nixlore.dev>
References: <152037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152037/commits/572d15947fa62d8ed1038eb98f1e19de2835ede8
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-darwin.nix      |  4 ++--
 .../patches/inline-c-cpp-fcompact-unwind.patch    | 15 +++++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/inline-c-cpp-fcompact-unwind.patch

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 5248523e0cd1..3f281e14d364 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -256,11 +256,11 @@ self: super: ({
     ] ++ (drv.libraryFrameworkDepends or []);
   }) super.streamly_0_8_1_1;
 
+  inline-c-cpp = appendPatch ./patches/inline-c-cpp-fcompact-unwind.patch super.inline-c-cpp;
+
 } // lib.optionalAttrs pkgs.stdenv.isAarch64 {  # aarch64-darwin
 
   # https://github.com/fpco/unliftio/issues/87
   unliftio = dontCheck super.unliftio;
 
-  # https://github.com/fpco/inline-c/issues/127
-  inline-c-cpp = dontCheck super.inline-c-cpp;
 })
diff --git a/pkgs/development/haskell-modules/patches/inline-c-cpp-fcompact-unwind.patch b/pkgs/development/haskell-modules/patches/inline-c-cpp-fcompact-unwind.patch
new file mode 100644
index 000000000000..81ca34173e65
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/inline-c-cpp-fcompact-unwind.patch
@@ -0,0 +1,15 @@
+diff --git a/inline-c-cpp/inline-c-cpp.cabal b/inline-c-cpp/inline-c-cpp.cabal
+index 9645dd7..6ab7b32 100644
+--- a/inline-c-cpp/inline-c-cpp.cabal
++++ b/inline-c-cpp/inline-c-cpp.cabal
+@@ -47,6 +47,10 @@ common cxx-opts
+     ghc-options:
+       -optcxx-std=c++11
+       -optcxx-Wall
++
++    if os(darwin)
++      ghc-options:
++        -fcompact-unwind
+   else
+     -- On GHC < 8.10, we have to emulate -optcxx by making the C compiler compile
+     -- C++. GCC accepts this via -std, whereas Clang requires us to change the
