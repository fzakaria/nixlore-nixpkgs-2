From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos(steam): link vulkan layers in gamescope
Date: Wed, 08 Feb 2023 17:42:22 +0000
Message-ID: <215343.patch.35e473aab175@nixpkgs.nixlore.dev>
In-Reply-To: <215343@nixpkgs.nixlore.dev>
References: <215343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215343/commits/35e473aab17591a236e6b32a7cbe9bdcb85ac682
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gamescope.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/gamescope.nix b/nixos/modules/programs/gamescope.nix
index ac2c7db0237d..85bf8f886dd8 100644
--- a/nixos/modules/programs/gamescope.nix
+++ b/nixos/modules/programs/gamescope.nix
@@ -6,6 +6,7 @@
 with lib; let
   cfg = config.programs.gamescope;
 
+  # wrapper that adds the default env, the default args.
   gamescope =
     let
       wrapperArgs =
@@ -18,6 +19,13 @@ with lib; let
       makeWrapper ${cfg.package}/bin/gamescope $out/bin/gamescope --inherit-argv0 \
         ${toString wrapperArgs}
     '';
+
+  # package with only the vulkan implicit layer
+  gamescope-vulkan-layers =
+    pkgs.runCommand "gamescope-vulkan-layers" { } ''
+      mkdir -p $out
+      ln -s ${cfg.package}/share $out/share
+    '';
 in
 {
   options.programs.gamescope = {
@@ -77,7 +85,8 @@ in
       };
     };
 
-    environment.systemPackages = mkIf (!cfg.capSysNice) [ gamescope ];
+    environment.systemPackages = [ gamescope-vulkan-layers ]
+      ++ lib.lists.optional (!cfg.capSysNice) gamescope;
   };
 
   meta.maintainers = with maintainers; [ nrdxp ];
