From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ghc: Pass --target to cc on Darwin
Date: Wed, 15 Sep 2021 22:39:53 +0000
Message-ID: <138070.patch.37c60356e3f8@nixpkgs.nixlore.dev>
In-Reply-To: <138070@nixpkgs.nixlore.dev>
References: <138070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138070/commits/37c60356e3f83c708a78a96fdd914b5ffc1f551c
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures that we compile for the correct target, even when Rosetta
is available.

See GHC #20162.
---
 pkgs/development/compilers/ghc/8.10.7.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
index e7ee1f272f88..cf841981e009 100644
--- a/pkgs/development/compilers/ghc/8.10.7.nix
+++ b/pkgs/development/compilers/ghc/8.10.7.nix
@@ -234,6 +234,9 @@ stdenv.mkDerivation (rec {
   ] ++ lib.optionals (targetPlatform == hostPlatform && hostPlatform.libc != "glibc" && !targetPlatform.isWindows) [
     "--with-iconv-includes=${libiconv}/include"
     "--with-iconv-libraries=${libiconv}/lib"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "CFLAGS=--target=${stdenv.hostPlatform.config}"
+    "CONF_CC_OPTS_STAGE2=--target=${stdenv.hostPlatform.config}"
   ] ++ lib.optionals (targetPlatform != hostPlatform) [
     "--enable-bootstrap-with-devel-snapshot"
   ] ++ lib.optionals useLdGold [
