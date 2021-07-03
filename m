From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.dpdk: remove alias
Date: Sat, 03 Jul 2021 04:16:29 +0000
Message-ID: <129073.patch.035c6b0ee9a0@nixpkgs.nixlore.dev>
In-Reply-To: <129073@nixpkgs.nixlore.dev>
References: <129073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129073/commits/035c6b0ee9a0ff5f8bec4227b82fc0fec972b744
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was causing evaluation errors in some instances.

Fixes https://github.com/NixOS/nixpkgs/issues/127275

(cherry picked from commit 0e82a3269727fb4c8e3d0b71a7048b465b3be8e4)
---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c88304589aa..9343baee0933 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20535,8 +20535,6 @@ in
 
     dpdk-kmods = callPackage ../os-specific/linux/dpdk-kmods { };
 
-    dpdk = throw "The dpdk driver has been renamed to dpdk-mods.";
-
     exfat-nofuse = callPackage ../os-specific/linux/exfat { };
 
     evdi = callPackage ../os-specific/linux/evdi { };
