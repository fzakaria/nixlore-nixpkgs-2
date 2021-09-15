From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ghc: Ensure that clang is hermetic
Date: Wed, 15 Sep 2021 22:39:54 +0000
Message-ID: <138070.patch.70257a979dd6@nixpkgs.nixlore.dev>
In-Reply-To: <138070@nixpkgs.nixlore.dev>
References: <138070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138070/commits/70257a979dd693d0b05f8fad49cd1675b8dff960
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC uses clang for its assembler on Darwin. However, previously we
failed to specify `CLANG`, meaning that the default value of
`CLANG=clang` would be used.
---
 pkgs/development/compilers/ghc/8.10.7.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
index cf841981e009..17ddcd303149 100644
--- a/pkgs/development/compilers/ghc/8.10.7.nix
+++ b/pkgs/development/compilers/ghc/8.10.7.nix
@@ -235,6 +235,8 @@ stdenv.mkDerivation (rec {
     "--with-iconv-includes=${libiconv}/include"
     "--with-iconv-libraries=${libiconv}/lib"
   ] ++ lib.optionals stdenv.isDarwin [
+    # N.B. GHC uses clang as its assembler on Darwin
+    "CLANG=${llvmPackages.clang}/bin/clang"
     "CFLAGS=--target=${stdenv.hostPlatform.config}"
     "CONF_CC_OPTS_STAGE2=--target=${stdenv.hostPlatform.config}"
   ] ++ lib.optionals (targetPlatform != hostPlatform) [
