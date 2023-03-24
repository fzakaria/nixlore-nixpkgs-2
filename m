From: "polynomialspace" <github@polynomial.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvmaf: add xxd to nativeBuildInputs
Date: Fri, 24 Mar 2023 16:34:15 +0000
Message-ID: <222913.patch.49b3864f656a@nixpkgs.nixlore.dev>
In-Reply-To: <222913@nixpkgs.nixlore.dev>
References: <222913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222913/commits/49b3864f656a8bd22f6842b0883b43ca1fbf0c2c
X-GitHub-Login: polynomialspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: https://github.com/Netflix/vmaf/issues/989
ref: https://github.com/Netflix/vmaf/commit/e691e4e6e7b79ce4ed22e97ce9cfafbb67260cf6
---
 pkgs/development/libraries/libvmaf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
index c0fc4d1556f3..55a08d59ed80 100644
--- a/pkgs/development/libraries/libvmaf/default.nix
+++ b/pkgs/development/libraries/libvmaf/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, meson, ninja, nasm }:
+{ lib, stdenv, fetchFromGitHub, fetchpatch, meson, ninja, nasm, xxd }:
 
 stdenv.mkDerivation rec {
   pname = "libvmaf";
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  nativeBuildInputs = [ meson ninja nasm ];
+  nativeBuildInputs = [ meson ninja nasm xxd ];
 
   mesonFlags = [ "-Denable_avx512=true" ];
 
