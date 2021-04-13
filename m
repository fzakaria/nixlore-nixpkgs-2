From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] ubootOdroidC4: Change used boot firmware to firmwareAmlogic
Date: Tue, 13 Apr 2021 21:46:57 +0000
Message-ID: <119371.patch.6dcba824f34d@nixpkgs.nixlore.dev>
In-Reply-To: <119371@nixpkgs.nixlore.dev>
References: <119371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371/commits/6dcba824f34d0fbebd62500f2802b9ecc3b130e1
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intent here is to reduce the sprawl of different mismatched sources
of truth with Amlogic board packaging.

Note that **this produces a different output** compared to before.
Though I cannot test, the output looks right.
---
 pkgs/misc/uboot/amlogic.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/misc/uboot/amlogic.nix b/pkgs/misc/uboot/amlogic.nix
index 1bfa1998ea48..926f1e512788 100644
--- a/pkgs/misc/uboot/amlogic.nix
+++ b/pkgs/misc/uboot/amlogic.nix
@@ -2,7 +2,6 @@
 , armTrustedFirmwareS905
 , armTrustedFirmwareTools
 , firmwareAmlogic
-, firmwareOdroidC4
 , libfaketime
 , meson-tools
 , meson64-tools
@@ -179,6 +178,6 @@ in
   ubootOdroidC4 = buildUBootMesonG12A {
     # Amlogic S905X3 / SM1, G12A compatible build
     defconfig = "odroid-c4_defconfig";
-    FIPDIR = "${firmwareOdroidC4}";
+    FIPDIR = "${firmwareAmlogic}/odroid-c4";
   };
 }
