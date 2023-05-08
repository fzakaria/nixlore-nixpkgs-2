From: "Aaqa Ishtyaq" <aaqaishtyaq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/iay: Fix iay package option
Date: Mon, 08 May 2023 09:59:04 +0000
Message-ID: <230645.patch.02a555f5d3a6@nixpkgs.nixlore.dev>
In-Reply-To: <230645@nixpkgs.nixlore.dev>
References: <230645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230645/commits/02a555f5d3a613b1d18cb51d26b63f2166a444c6
X-GitHub-Login: aaqaishtyaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Aaqa Ishtyaq <aaqaishtyaq@gmail.com>
---
 nixos/modules/programs/iay.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/iay.nix b/nixos/modules/programs/iay.nix
index 1fa00e43795a..9164f5cb6486 100644
--- a/nixos/modules/programs/iay.nix
+++ b/nixos/modules/programs/iay.nix
@@ -2,11 +2,11 @@
 
 let
   cfg = config.programs.iay;
-  inherit (lib) mkEnableOption mkIf mkOption mkPackageOption optionalString types;
+  inherit (lib) mkEnableOption mkIf mkOption mkPackageOptionMD optionalString types;
 in {
   options.programs.iay = {
     enable = mkEnableOption (lib.mdDoc "iay");
-    package = mkPackageOption pkgs "iay" {};
+    package = mkPackageOptionMD pkgs "iay" {};
 
     minimalPrompt = mkOption {
       type = types.bool;
