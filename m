From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfsUnstable: re-use stdenv for broken tag
Date: Wed, 15 Mar 2023 10:22:11 +0000
Message-ID: <221294.patch.8ebad53a24e3@nixpkgs.nixlore.dev>
In-Reply-To: <221294@nixpkgs.nixlore.dev>
References: <221294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221294/commits/8ebad53a24e304b3151970c052fd9b0d59845343
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index cd31cb14fa09..1a6d077aa242 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -238,11 +238,11 @@ in {
     #   zfs-2.1.9<=x<=2.1.10 is broken with aarch64-linux-6.2
     #   for future releases, please delete this condition.
     kernelCompatible =
-      if kernel.stdenv.isx86_64
+      if stdenv'.isx86_64
       then kernel.kernelOlder "6.3"
       else kernel.kernelOlder "6.2";
     latestCompatibleLinuxPackages =
-      if kernel.stdenv.isx86_64
+      if stdenv'.isx86_64
       then linuxPackages_6_2
       else linuxPackages_6_1;
 
