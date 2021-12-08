From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/72] ghcWithPackages: GHC 8.10.7 still needs LLVM for aarch64-darwin
Date: Wed, 08 Dec 2021 09:02:11 +0000
Message-ID: <149568.patch.dc80b6913c58@nixpkgs.nixlore.dev>
In-Reply-To: <149568@nixpkgs.nixlore.dev>
References: <149568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149568/commits/dc80b6913c582bebb3cd8f4c2df480feee94a5ce
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This check was wrong and caused by a bit of confusion on my part.
GHC >= 8.10.5 && < 9 supports aarch64-darwin via LLVM and GHC >= 9.2.1
introduces the NCG backend for aarch64-darwin.

(cherry picked from commit 2f98c1824c750c2d0c6440b8c57a039092cb0cd3)
---
 pkgs/development/haskell-modules/with-packages-wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index 7b85d01876ed..e20456b86075 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -5,7 +5,7 @@
     stdenv.targetPlatform.isx86
     stdenv.targetPlatform.isPowerPC
     stdenv.targetPlatform.isSparc
-  ] ++ lib.optionals (lib.versionAtLeast ghc.version "9.2" || ghc.version == "8.10.7") [
+  ] ++ lib.optionals (lib.versionAtLeast ghc.version "9.2") [
     (stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isDarwin)
     # TODO(@sternenseemann): Is armv7a supported for iOS?
   ]))
