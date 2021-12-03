From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/33] nixos/top-level.nix: Make independent of systemd.package
Date: Fri, 03 Dec 2021 16:06:42 +0000
Message-ID: <148456.patch.8313fd36f4e7@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/8313fd36f4e71da13ff516ba109862f7afa3fa83
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 1 -
 nixos/modules/system/boot/stage-2.nix         | 3 +++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index b2f5148d69cf..8548d875a412 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -31,7 +31,6 @@ let
     buildCommand = systemBuilder;
 
     inherit (pkgs) coreutils;
-    systemd = config.systemd.package;
     shell = "${pkgs.bash}/bin/sh";
     su = "${pkgs.shadow.su}/bin/su";
     utillinux = pkgs.util-linux;
diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index dd64c374203c..eb89c0b86464 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -104,6 +104,9 @@ in
 
     system.build.bootStage2 = bootStage2;
 
+    system.systemBuilderAttrs = {
+      systemd = config.systemd.package;
+    };
     system.systemBuilderCommands = ''
       cp ${config.system.build.bootStage2} $out/init
       substituteInPlace $out/init --subst-var-by systemConfig $out
