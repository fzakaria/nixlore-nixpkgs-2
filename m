From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] raspberrypifw-master: passthru.version
Date: Mon, 02 May 2022 19:56:47 +0000
Message-ID: <171308.patch.6f6629764495@nixpkgs.nixlore.dev>
In-Reply-To: <171308@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308/commits/6f66297644954d4da13bd258b5093539f9982b27
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/raspberrypi/master.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/master.nix b/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
index fd0cf469e568..ca21668effdf 100644
--- a/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
+++ b/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
@@ -26,12 +26,13 @@ stdenvNoCC.mkDerivation rec {
   dontBuild = true;
   dontFixup = true;
 
+  passthru.verinfo = verinfo;
+
   meta = with lib; {
     description = "Firmware for the Raspberry Pi board (unstable master branch)";
     homepage = "https://github.com/raspberrypi/firmware";
     license = licenses.unfreeRedistributableFirmware; # See https://github.com/raspberrypi/firmware/blob/master/boot/LICENCE.broadcom
     maintainers = with maintainers; [ dezgeg ];
     broken = stdenvNoCC.isDarwin; # Hash mismatch on source, mystery.
-    inherit verinfo;
   };
 }
