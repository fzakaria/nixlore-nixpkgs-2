From: "Jonathan Strickland" <djanatyn@zubkoland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] linuxPackages.gvusb2: fix lib usage
Date: Sat, 16 Jan 2021 19:08:36 +0000
Message-ID: <109560.patch.6793a4d14bca@nixpkgs.nixlore.dev>
In-Reply-To: <109560@nixpkgs.nixlore.dev>
References: <109560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109560/commits/6793a4d14bca9fa99d47fffb25022122839b08b8
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/os-specific/linux/gvusb2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/gvusb2/default.nix b/pkgs/os-specific/linux/gvusb2/default.nix
index 631d1d81c3d9..14186fe92388 100644
--- a/pkgs/os-specific/linux/gvusb2/default.nix
+++ b/pkgs/os-specific/linux/gvusb2/default.nix
@@ -20,9 +20,9 @@ in stdenv.mkDerivation rec {
     "INSTALL_MOD_PATH=$(out)"
   ];
 
-  patches = with lib; [
+  patches = [
     ./Makefile.patch
-  ] ++ (optional (versionOlder kernel.version "5.7") ./vfl_type_grabber.patch);
+  ] ++ (lib.optional (lib.versionOlder lib.kernel.version "5.7") ./vfl_type_grabber.patch);
 
   installPhase = ''
     install -D gvusb2-sound.ko $out/${kerneldir}/extra/gvusb2-sound.ko
