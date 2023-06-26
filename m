From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdrplay: avoid using alias libusb
Date: Mon, 26 Jun 2023 01:55:42 +0000
Message-ID: <239852.patch.db7f1ee5748e@nixpkgs.nixlore.dev>
In-Reply-To: <239852@nixpkgs.nixlore.dev>
References: <239852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239852/commits/db7f1ee5748edc1ab2ab48d24c7f2208138ece4c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/sdrplay/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/sdrplay/default.nix b/pkgs/applications/radio/sdrplay/default.nix
index 84fe590b38da..8e7c14ec5e24 100644
--- a/pkgs/applications/radio/sdrplay/default.nix
+++ b/pkgs/applications/radio/sdrplay/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, autoPatchelfHook, udev, libusb }:
+{ stdenv, lib, fetchurl, autoPatchelfHook, udev, libusb1 }:
 let
   arch =
     if stdenv.isx86_64 then "x86_64"
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoPatchelfHook ];
 
-  buildInputs = [ libusb udev stdenv.cc.cc.lib ];
+  buildInputs = [ libusb1 udev stdenv.cc.cc.lib ];
 
   unpackPhase = ''
     sh "$src" --noexec --target source
