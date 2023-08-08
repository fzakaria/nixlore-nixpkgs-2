From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] libgcc: add glibc as a buildInput
Date: Tue, 08 Aug 2023 09:36:57 +0000
Message-ID: <247900.patch.383d62d94c31@nixpkgs.nixlore.dev>
In-Reply-To: <247900@nixpkgs.nixlore.dev>
References: <247900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247900/commits/383d62d94c31a8094154a4b5346679d204a2f0f8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is necessary in order to prevent gcc from switching on
`inhibit_libc`, which cripples the `libgcc_s.so` unwinder.
---
 pkgs/development/libraries/gcc/libgcc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/gcc/libgcc/default.nix b/pkgs/development/libraries/gcc/libgcc/default.nix
index 382140fd80c5..d3f1ce2a27d6 100644
--- a/pkgs/development/libraries/gcc/libgcc/default.nix
+++ b/pkgs/development/libraries/gcc/libgcc/default.nix
@@ -38,6 +38,7 @@ in stdenvNoLibs.mkDerivation (finalAttrs: {
   strictDeps = true;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ libiberty ];
+  buildInputs = [ glibc ];
 
   postUnpack = ''
     mkdir -p ./build
