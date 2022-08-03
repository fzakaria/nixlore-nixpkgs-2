From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] xanmod-kernels: set suffix to a default value
Date: Wed, 03 Aug 2022 18:16:57 +0000
Message-ID: <185043.patch.ee9030c8bd0e@nixpkgs.nixlore.dev>
In-Reply-To: <185043@nixpkgs.nixlore.dev>
References: <185043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185043/commits/ee9030c8bd0ebc613961a6cef7e89926ae40621a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d726818c37f747124097311e72cf794f5a802dfe)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 6786c02d6158..13a1cb4c4206 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -3,17 +3,15 @@
 let
   ltsVariant = {
     version = "5.15.54";
-    suffix = "xanmod1";
     hash = "sha256-0Odo+ZrQok3MMPl/512F8kIQ31mGZH6e9FyVVpXrYf0=";
   };
 
   edgeVariant = {
     version = "5.18.11";
-    suffix = "xanmod1";
     hash = "sha256-UPLwaEWhBu1yriCUJu9L/B8yy+1zxnTQzHaKlT507UY=";
   };
 
-  xanmodKernelFor = { version, suffix, hash }: buildLinux (args // rec {
+  xanmodKernelFor = { version, suffix ? "xanmod1", hash }: buildLinux (args // rec {
     inherit version;
     modDirVersion = "${version}-${suffix}";
 
