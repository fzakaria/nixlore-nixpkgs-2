From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmpi: re-enable fortran on aarch64-darwin
Date: Tue, 29 Jun 2021 09:37:11 +0000
Message-ID: <128606.patch.cca086901537@nixpkgs.nixlore.dev>
In-Reply-To: <128606@nixpkgs.nixlore.dev>
References: <128606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128606/commits/cca086901537588d4a9e4afabd7f16a5a8ac7300
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by disabling stackprotector hardening
---
 pkgs/development/libraries/openmpi/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index b264c85a913c..35708c0ac016 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -15,7 +15,7 @@
 , fabricSupport ? stdenv.isLinux && stdenv.isx86_64
 
 # Enable Fortran support
-, fortranSupport ? !(stdenv.isDarwin && stdenv.isAarch64)
+, fortranSupport ? true
 }:
 
 assert !cudaSupport || cudatoolkit != null;
@@ -73,6 +73,16 @@ in stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # disable stackprotector on aarch64-darwin for now
+  # https://github.com/NixOS/nixpkgs/issues/127608
+  #
+  # build error:
+  #
+  # /private/tmp/nix-build-openmpi-4.1.1.drv-0/ccg7QqR8.s:13:15: error: index must be an integer in range [-256, 255].
+  #         ldr     x2, [x2, ___stack_chk_guard];momd
+  #
+  hardeningDisable = lib.optionals (stdenv.isAarch64 && stdenv.isDarwin) [ "stackprotector" ];
+
   postInstall = ''
     rm -f $out/lib/*.la
    '';
