From: "leo60228" <leo@60228.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] linux_rpi: 5.10.52-1.20210805 -> 5.10.52-1.20211029
Date: Thu, 04 Nov 2021 19:40:04 +0000
Message-ID: <144649.patch.3d8e3de6269d@nixpkgs.nixlore.dev>
In-Reply-To: <144649@nixpkgs.nixlore.dev>
References: <144649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144649/commits/3d8e3de6269d4ecf7fd507459ddcd49a201f696e
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-rpi.nix | 5 +++--
 pkgs/top-level/aliases.nix                  | 2 ++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index 17d24c187d5a..b550c0cdb158 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -3,7 +3,8 @@
 let
   # NOTE: raspberrypifw & raspberryPiWirelessFirmware should be updated with this
   modDirVersion = "5.10.52";
-  tag = "1.20210805";
+  tag = "1.20211029"; # commit seems to be wrong, same as 1.20211007 and doesn't match firmware
+  rev = "84dc624be6ae704fdb3c413b7d86315cf49fbb0b";
 in
 lib.overrideDerivation (buildLinux (args // {
   version = "${modDirVersion}-${tag}";
@@ -12,7 +13,7 @@ lib.overrideDerivation (buildLinux (args // {
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "linux";
-    rev = tag;
+    inherit rev;
     sha256 = "1j71xblflslfi4c3zx2srw6fahnhp3bjx4yjfqrp39kzaa41ij0b";
   };
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 38189f6ae296..729d13f86847 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -455,6 +455,8 @@ mapAliases ({
   links = links2; # added 2016-01-31
   linux_rpi0 = linuxKernel.kernels.linux_rpi1;
   linuxPackages_rpi0 = linuxKernel.packages.linux_rpi1;
+  linux_rpi02w = linuxKernel.kernels.linux_rpi3;
+  linuxPackages_rpi02w = linuxKernel.packages.linux_rpi3;
   linuxPackages_rt_5_4 = linuxKernel.packages.linux_rt_5_4;
   linuxPackages_rt_5_10 = linuxKernel.packages.linux_rt_5_10;
   linuxPackages_rt_5_11 = linuxKernel.packages.linux_rt_5_11;
