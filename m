From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] ubootLibretechAC: init
Date: Tue, 13 Apr 2021 21:47:02 +0000
Message-ID: <119371.patch.f02c05e056b9@nixpkgs.nixlore.dev>
In-Reply-To: <119371@nixpkgs.nixlore.dev>
References: <119371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371/commits/f02c05e056b9bef1b8ebc445a3046432a68d4314
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/amlogic.nix     | 6 ++++++
 pkgs/top-level/all-packages.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/misc/uboot/amlogic.nix b/pkgs/misc/uboot/amlogic.nix
index 8c1c5062d34a..c4b3c1e1124c 100644
--- a/pkgs/misc/uboot/amlogic.nix
+++ b/pkgs/misc/uboot/amlogic.nix
@@ -170,6 +170,12 @@ in
 {
   inherit buildUBootMesonG12A;
 
+  ubootLibretechAC = buildUBootMesonGXL {
+    # Amlogic S805X
+    defconfig = "libretech-ac_defconfig";
+    FIPDIR = "${firmwareAmlogic}/lafrite";
+  };
+
   ubootOdroidC2 = buildUBoot {
     # Amlogic S905 / GXBB
     # This uses a bespoke build because while it's GXBB, the binaries from the
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c774b19a109..46dfb0d160f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20748,6 +20748,7 @@ in
   inherit (callPackage ../misc/uboot/amlogic.nix {})
     buildUBootMesonG12A
     buildUBootMesonGXL
+    ubootLibretechAC
     ubootOdroidC2
     ubootOdroidC4
   ;
