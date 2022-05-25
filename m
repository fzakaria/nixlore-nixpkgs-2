From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.vendor-reset: enable parallel building
Date: Wed, 25 May 2022 12:26:07 +0000
Message-ID: <174498.patch.a2f9409134e1@nixpkgs.nixlore.dev>
In-Reply-To: <174498@nixpkgs.nixlore.dev>
References: <174498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174498/commits/a2f9409134e1cc548015b4ca34855433e730a148
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j48.

(cherry picked from commit 9dab6bc07744790f5ca081fd9af07db1547bfaf5)
---
 pkgs/os-specific/linux/vendor-reset/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
index f0a47b9e7518..d82c5ff58b41 100644
--- a/pkgs/os-specific/linux/vendor-reset/default.nix
+++ b/pkgs/os-specific/linux/vendor-reset/default.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation rec {
     install -D vendor-reset.ko -t "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/misc/"
   '';
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     description = "Linux kernel vendor specific hardware reset module";
     homepage = "https://github.com/gnif/vendor-reset";
