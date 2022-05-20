From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_hobbits:_0.52.0_=E2=86=92_0.53.1,_fix_build_on_aarc?= =?utf-8?q?h64-linux?=
Date: Fri, 20 May 2022 12:13:37 +0000
Message-ID: <173757.patch.610d4925e393@nixpkgs.nixlore.dev>
In-Reply-To: <173757@nixpkgs.nixlore.dev>
References: <173757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173757/commits/610d4925e393d730dd35ff89be999ff2749a9b6e
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/hobbits/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/graphics/hobbits/default.nix b/pkgs/tools/graphics/hobbits/default.nix
index 477c6bea249a..cf3377d383ed 100644
--- a/pkgs/tools/graphics/hobbits/default.nix
+++ b/pkgs/tools/graphics/hobbits/default.nix
@@ -1,16 +1,16 @@
 { lib, stdenv, mkDerivation, fetchFromGitHub
-, cmake, pkg-config, fftw, libpcap, libusb1, python3
+, cmake, pkg-config, pffft, libpcap, libusb1, python3
 }:
 
 mkDerivation rec {
   pname = "hobbits";
-  version = "0.52.0";
+  version = "0.53.1";
 
   src = fetchFromGitHub {
     owner = "Mahlet-Inc";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-GZHBkBRt1ySItV+h5rdvey7KwdUWh5+rgztXh6HW3Js=";
+    sha256 = "sha256-dMFsv2M96+65JxTOq0CG+vm7a75GkD7N7PmbsyZ2Fog=";
   };
 
   postPatch = ''
@@ -20,10 +20,12 @@ mkDerivation rec {
       --replace "[Mystery Build]" "${version}"
   '';
 
-  buildInputs = [ fftw libpcap libusb1 python3 ];
+  buildInputs = [ pffft libpcap libusb1 python3 ];
 
   nativeBuildInputs = [ cmake pkg-config ];
 
+  NIX_CFLAGS_COMPILE = lib.optional stdenv.hostPlatform.isAarch64 "-Wno-error=narrowing";
+
   meta = with lib; {
     description = "A multi-platform GUI for bit-based analysis, processing, and visualization";
     homepage = "https://github.com/Mahlet-Inc/hobbits";
