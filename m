From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libbladerf: 2.4.0 -> 2.5.0
Date: Thu, 04 May 2023 19:35:46 +0000
Message-ID: <229954.patch.6679ceb53f6d@nixpkgs.nixlore.dev>
In-Reply-To: <229954@nixpkgs.nixlore.dev>
References: <229954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229954/commits/6679ceb53f6d3c3f8e637034f5e3792363c6fcf7
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libbladeRF/default.nix          | 26 ++++---------------
 1 file changed, 5 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/libbladeRF/default.nix b/pkgs/development/libraries/libbladeRF/default.nix
index 2f453a38b8de..1a8002947abd 100644
--- a/pkgs/development/libraries/libbladeRF/default.nix
+++ b/pkgs/development/libraries/libbladeRF/default.nix
@@ -1,22 +1,16 @@
 { stdenv, lib, fetchFromGitHub, fetchpatch, pkg-config, cmake, git, doxygen, help2man, ncurses, tecla
 , libusb1, udev }:
-let
-  # fetch submodule
-  noos = fetchFromGitHub {
-    owner = "analogdevicesinc";
-    repo = "no-OS";
-    rev = "0bba46e6f6f75785a65d425ece37d0a04daf6157";
-    sha256 = "0is79dhsyp9xmlnfdr1i5s1c22ipjafk9d35jpn5dynpvj86m99c";
-  };
-in stdenv.mkDerivation rec {
+
+stdenv.mkDerivation rec {
   pname = "libbladeRF";
-  version = "2.4.1";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "Nuand";
     repo = "bladeRF";
     rev = "libbladeRF_v${version}";
-    sha256 = "05axh51lrzxpz2qfswnjwxpfk3mlsv2wc88dd12gfr1karn5jwz9";
+    sha256 = "sha256-H40w5YKp6M3QLrsPhILEnJiWutCYLtbgC4a63sV397Q=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [ cmake pkg-config git doxygen help2man ];
@@ -25,11 +19,6 @@ in stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.isLinux [ udev ]
     ++ lib.optionals stdenv.isDarwin [ ncurses ];
 
-
-  postUnpack = ''
-    cp -r ${noos}/* source/thirdparty/analogdevicesinc/no-OS/
-  '';
-
   # Fixup shebang
   prePatch = "patchShebangs host/utilities/bladeRF-cli/src/cmd/doc/generate.bash";
 
@@ -46,11 +35,6 @@ in stdenv.mkDerivation rec {
     "-DBLADERF_GROUP=bladerf"
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Needed with GCC 12
-    "-Wno-error=array-bounds"
-  ];
-
   hardeningDisable = [ "fortify" ];
 
   meta = with lib; {
