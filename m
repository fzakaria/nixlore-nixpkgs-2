From: "Andreas Vollert" <acv@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: fix check for latestCompatibleLinuxPackages
Date: Wed, 17 May 2023 16:30:20 +0000
Message-ID: <232460.patch.9cae9ca3a02a@nixpkgs.nixlore.dev>
In-Reply-To: <232460@nixpkgs.nixlore.dev>
References: <232460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232460/commits/9cae9ca3a02a247124a34214e197ac6cf60713da
X-GitHub-Login: hydrogenoxide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/stable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/stable.nix b/pkgs/os-specific/linux/zfs/stable.nix
index 48c58874cfef..25fa96b9b6e5 100644
--- a/pkgs/os-specific/linux/zfs/stable.nix
+++ b/pkgs/os-specific/linux/zfs/stable.nix
@@ -16,8 +16,8 @@ callPackage ./generic.nix args {
     else kernel.kernelOlder "6.2";
   latestCompatibleLinuxPackages =
     if stdenv'.isx86_64
-    then linuxKernel.packages.linux_6_1
-    else linuxKernel.packages.linux_6_2;
+    then linuxKernel.packages.linux_6_2
+    else linuxKernel.packages.linux_6_1;
 
   # this package should point to the latest release.
   version = "2.1.11";
