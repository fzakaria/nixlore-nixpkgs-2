From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] ghcWithPackages: rename withLLVM to useLLVM
Date: Thu, 25 Nov 2021 19:39:44 +0000
Message-ID: <147404.patch.580721e49f57@nixpkgs.nixlore.dev>
In-Reply-To: <147404@nixpkgs.nixlore.dev>
References: <147404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147404/commits/580721e49f57b4fec5986f5a206bb90979721a00
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

useLLVM is what we are using in the GHC derivations already -- for
better or for worse -- so we should rename the argument here for
consistency which we are free to do as this is purely internal at the
moment (with overriding being impossible).

(cherry picked from commit c32095b400076b89d63920805dc95533607e78d2)
---
 pkgs/development/haskell-modules/with-packages-wrapper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index e20456b86075..f7bebbc4aa07 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, ghc, llvmPackages, packages, symlinkJoin, makeWrapper
 # Include LLVM by default if GHC doesn't have native code generation support
 # See https://gitlab.haskell.org/ghc/ghc/-/wikis/platforms
-, withLLVM ? !(lib.any lib.id ([
+, useLLVM ? !(lib.any lib.id ([
     stdenv.targetPlatform.isx86
     stdenv.targetPlatform.isPowerPC
     stdenv.targetPlatform.isSparc
@@ -59,7 +59,7 @@ let
                   ([ llvmPackages.llvm ]
                    ++ lib.optional stdenv.targetPlatform.isDarwin llvmPackages.clang);
 in
-if paths == [] && !withLLVM then ghc else
+if paths == [] && !useLLVM then ghc else
 symlinkJoin {
   # this makes computing paths from the name attribute impossible;
   # if such a feature is needed, the real compiler name should be saved
@@ -82,7 +82,7 @@ symlinkJoin {
           ${lib.optionalString (ghc.isGhcjs or false)
             ''--set NODE_PATH "${ghc.socket-io}/lib/node_modules"''
           } \
-          ${lib.optionalString withLLVM ''--prefix "PATH" ":" "${llvm}"''}
+          ${lib.optionalString useLLVM ''--prefix "PATH" ":" "${llvm}"''}
       fi
     done
 
