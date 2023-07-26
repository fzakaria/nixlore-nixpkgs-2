From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] uboot: init ubootEnvTools
Date: Wed, 26 Jul 2023 09:35:09 +0000
Message-ID: <245511.patch.90623dfbdfef@nixpkgs.nixlore.dev>
In-Reply-To: <245511@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511/commits/90623dfbdfefbbe41d14d4486e34ff9591b2a710
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The U-Boot environment tools are intended to be used on the board itself
to access U-Boot's environment variables.
---
 pkgs/misc/uboot/default.nix     | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 18 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 7a8811a5492c..6c35ea068912 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -214,6 +214,23 @@ in
     };
   };
 
+  ubootEnvTools = buildUBoot {
+    pname = "uboot-envtools-only_defconfig";
+    defconfig = "tools-only_defconfig";
+    installDir = "$out/bin";
+    hardeningDisable = [ ];
+    dontStrip = false;
+    extraMeta.platforms = lib.platforms.linux;
+    extraMakeFlags = [ "envtools" ];
+    filesToInstall = [ "tools/env/fw_printenv" ];
+    postInstall = ''
+      # from u-boot's tools/env/README:
+      # "You should then create a symlink from fw_setenv to fw_printenv. They
+      # use the same program and its function depends on its basename."
+      ln -sf fw_printenv $out/bin/fw_setenv
+    '';
+  };
+
   ubootPythonTools = lib.recurseIntoAttrs (callPackages ./python.nix { });
 
   ubootA20OlinuxinoLime = buildUBoot {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aea5f48c6eec..428bd5314a3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10261,6 +10261,7 @@ with pkgs;
   inherit (callPackage ../misc/uboot { })
     buildUBoot
     ubootTools
+    ubootEnvTools
     ubootPythonTools
     ubootA20OlinuxinoLime
     ubootA20OlinuxinoLime2EMMC
