From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] azure: Update metadata mount sr0 -> cdrom
Date: Sun, 04 Jun 2023 08:48:26 +0000
Message-ID: <235902.patch.ee438632251b@nixpkgs.nixlore.dev>
In-Reply-To: <235902@nixpkgs.nixlore.dev>
References: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902/commits/ee438632251b8851c15d2596481ecd4fe8bc63e0
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-init.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/azure-init.nix b/nixos/modules/virtualisation/azure-init.nix
index da1d3be4e729..966719c2b390 100644
--- a/nixos/modules/virtualisation/azure-init.nix
+++ b/nixos/modules/virtualisation/azure-init.nix
@@ -1,5 +1,5 @@
-{ config, lib, pkgs, ... }:
-{
+{ config, lib, pkgs, ... }: {
   # Azure metadata is available as a CD-ROM drive.
-  fileSystems."/metadata".device = "/dev/sr0";
+  # But only before azure-signal-ready.service have run
+  fileSystems."/metadata".device = "/dev/cdrom";
 }
\ No newline at end of file
