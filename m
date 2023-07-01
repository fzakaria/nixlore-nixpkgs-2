From: "Fugoes" <fugoes.qa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Remove udev from openfpgaloader's darwin dependency
Date: Sat, 01 Jul 2023 01:36:16 +0000
Message-ID: <240830.patch.c642f73df754@nixpkgs.nixlore.dev>
In-Reply-To: <240830@nixpkgs.nixlore.dev>
References: <240830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240830/commits/c642f73df754ebbc1ef3c276603ab62c86202764
X-GitHub-Login: Fugoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/fpga/openfpgaloader/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/embedded/fpga/openfpgaloader/default.nix b/pkgs/development/embedded/fpga/openfpgaloader/default.nix
index b71e89f2de61..586c67e03abd 100644
--- a/pkgs/development/embedded/fpga/openfpgaloader/default.nix
+++ b/pkgs/development/embedded/fpga/openfpgaloader/default.nix
@@ -26,10 +26,9 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libftdi1
     libusb1
-    udev
     hidapi
     zlib
-  ];
+  ] ++ lib.optionals (!stdenv.isDarwin) [ udev ];
 
   meta = with lib; {
     description = "Universal utility for programming FPGAs";
