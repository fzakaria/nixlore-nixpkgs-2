From: "jakobrs" <jakobrs100@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: add autoEntries option
Date: Fri, 05 Jun 2020 16:29:33 +0000
Message-ID: <89551.patch.5f7b6c63d46e@nixpkgs.nixlore.dev>
In-Reply-To: <89551@nixpkgs.nixlore.dev>
References: <89551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89551/commits/5f7b6c63d46e247f987ac8ac9f5263638d85b22c
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/systemd-boot/systemd-boot-builder.py   |  2 ++
 .../system/boot/loader/systemd-boot/systemd-boot.nix   | 10 +++++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index f48a085ce57a..80f0fc42d05a 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -52,6 +52,8 @@ def write_loader_conf(profile, generation):
             f.write("default nixos-generation-%d\n" % (generation))
         if not @editor@:
             f.write("editor 0\n");
+        if not @autoEntries@:
+            f.write("auto-entries 0\n");
         f.write("console-mode @consoleMode@\n");
     os.rename("@efiSysMountPoint@/loader/loader.conf.tmp", "@efiSysMountPoint@/loader/loader.conf")
 
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 22d459ceb04f..a06aa216bd65 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -24,7 +24,7 @@ let
 
     configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
 
-    inherit (cfg) consoleMode;
+    inherit (cfg) consoleMode autoEntries;
 
     inherit (efi) efiSysMountPoint canTouchEfiVariables;
 
@@ -115,6 +115,14 @@ in {
         '';
       };
     };
+
+    autoEntries = mkOption {
+      default = true;
+
+      type = types.bool;
+
+      description = "Whether to automatically add Windows, EFI Shell, and Default Loader if found";
+    };
   };
 
   config = mkIf cfg.enable {
