From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/33] nixos/top-level.nix: Make independent of boot modules
Date: Fri, 03 Dec 2021 16:06:45 +0000
Message-ID: <148456.patch.a7a1438c1539@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456/commits/a7a1438c1539aef4f4b7ba4046be010359415565
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/bootable.nix  | 7 +++++++
 nixos/modules/system/activation/top-level.nix | 4 ----
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/activation/bootable.nix b/nixos/modules/system/activation/bootable.nix
index 8fe1fb5ca61e..20bcca824e97 100644
--- a/nixos/modules/system/activation/bootable.nix
+++ b/nixos/modules/system/activation/bootable.nix
@@ -68,5 +68,12 @@ in
 
       echo -n "${config.boot.kernelPackages.stdenv.hostPlatform.system}" > $out/system
     '';
+    system.systemBuilderAttrs = {
+      kernelParams = config.boot.kernelParams;
+      installBootLoader =
+        config.system.build.installBootLoader
+          or "echo 'Warning: do not know how to make this configuration bootable; please enable a boot loader.' 1>&2; true";
+
+    };
   };
 }
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 8548d875a412..79ba60c3e805 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -35,10 +35,6 @@ let
     su = "${pkgs.shadow.su}/bin/su";
     utillinux = pkgs.util-linux;
 
-    kernelParams = config.boot.kernelParams;
-    installBootLoader =
-      config.system.build.installBootLoader
-      or "echo 'Warning: do not know how to make this configuration bootable; please enable a boot loader.' 1>&2; true";
     nixosLabel = config.system.nixos.label;
 
     # Needed by switch-to-configuration.
