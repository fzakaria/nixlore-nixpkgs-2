From: "Fugoes" <fugoes.qa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Use availableOn
Date: Sat, 01 Jul 2023 01:36:17 +0000
Message-ID: <240830.patch.9a746b2b80f6@nixpkgs.nixlore.dev>
In-Reply-To: <240830@nixpkgs.nixlore.dev>
References: <240830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240830/commits/9a746b2b80f6c3467634360bd272a4bc6af14741
X-GitHub-Login: Fugoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/fpga/openfpgaloader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/embedded/fpga/openfpgaloader/default.nix b/pkgs/development/embedded/fpga/openfpgaloader/default.nix
index 586c67e03abd..c7658c934126 100644
--- a/pkgs/development/embedded/fpga/openfpgaloader/default.nix
+++ b/pkgs/development/embedded/fpga/openfpgaloader/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     libusb1
     hidapi
     zlib
-  ] ++ lib.optionals (!stdenv.isDarwin) [ udev ];
+  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform udev) [ udev ];
 
   meta = with lib; {
     description = "Universal utility for programming FPGAs";
