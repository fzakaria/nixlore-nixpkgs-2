From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] ubootOdroidC2: Change used boot firmware to firmwareAmlogic
Date: Tue, 13 Apr 2021 21:46:52 +0000
Message-ID: <119371.patch.4ffbc060e983@nixpkgs.nixlore.dev>
In-Reply-To: <119371@nixpkgs.nixlore.dev>
References: <119371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371/commits/4ffbc060e9837c800de82207db2196cf28167805
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intent here is to reduce the sprawl of different mismatched sources
of truth with Amlogic board packaging.

Note that **this produces a different output** compared to before.
Though I cannot test, the output looks right.
---
 pkgs/misc/uboot/amlogic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/uboot/amlogic.nix b/pkgs/misc/uboot/amlogic.nix
index fed0f1837ba7..13de78afc6df 100644
--- a/pkgs/misc/uboot/amlogic.nix
+++ b/pkgs/misc/uboot/amlogic.nix
@@ -2,7 +2,7 @@
 , buildPackages
 , armTrustedFirmwareS905
 , armTrustedFirmwareTools
-, firmwareOdroidC2
+, firmwareAmlogic
 , firmwareOdroidC4
 , meson-tools
 }:
@@ -22,7 +22,7 @@
       meson-tools
     ];
 
-    FIPDIR = firmwareOdroidC2;
+    FIPDIR = "${firmwareAmlogic}/odroid-c2";
     BL31 = "${armTrustedFirmwareS905}/bl31.bin";
 
     postBuild = ''
