From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 13 Jan 2021 11:25:52 +0000
Message-ID: <109267.patch.a367ebf4e7a5@nixpkgs.nixlore.dev>
In-Reply-To: <109267@nixpkgs.nixlore.dev>
References: <109267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109267/commits/a367ebf4e7a50f91a25e63ca4daa1fb3de132a02
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pascal Bach <pascal.bach@nextrem.ch>
---
 nixos/modules/programs/droidcam.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/droidcam.nix b/nixos/modules/programs/droidcam.nix
index 3b6a33c59ac4..9843a1f5be25 100644
--- a/nixos/modules/programs/droidcam.nix
+++ b/nixos/modules/programs/droidcam.nix
@@ -3,11 +3,11 @@
 with lib;
 
 {
-  options.services.droidcam = {
+  options.programs.droidcam = {
     enable = mkEnableOption "DroidCam client";
   };
 
-  config = lib.mkIf cfg.enable {
+  config = lib.mkIf config.programs.droidcam.enable {
     environment.systemPackages = [ pkgs.droidcam ];
 
     boot.extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
