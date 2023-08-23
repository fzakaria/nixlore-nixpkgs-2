From: "Technofab" <admin@technofab.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd-boot: add boot counting feature
Date: Wed, 23 Aug 2023 09:23:07 +0000
Message-ID: <250937.patch.26fb3d93053a@nixpkgs.nixlore.dev>
In-Reply-To: <250937@nixpkgs.nixlore.dev>
References: <250937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250937/commits/26fb3d93053a433d8a0127edeecbc2a5d4cd43bd
X-GitHub-Login: TECHNOFAB11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boot counting makes automatic rollbacks on critical (boot) errors possible which should fit perfectly with NixOS' generations. More info: https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/
---
 .../systemd-boot/systemd-boot-builder.py      |  9 ++++---
 .../boot/loader/systemd-boot/systemd-boot.nix | 25 ++++++++++++++++++-
 2 files changed, 29 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index a040518a5a575..18e91ea35893a 100755
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -56,6 +56,7 @@ def generation_conf_filename(profile: Optional[str], generation: int, specialisa
         "generation",
         str(generation),
         f"specialisation-{specialisation}" if specialisation else None,
+        f"+{tries}" if @tries@ > 0 else None,
     ]
     return "-".join(p for p in pieces if p) + ".conf"
 
@@ -66,8 +67,8 @@ def write_loader_conf(profile: Optional[str], generation: int, specialisation: O
             f.write("timeout @timeout@\n")
         f.write("default %s\n" % generation_conf_filename(profile, generation, specialisation))
         if not @editor@:
-            f.write("editor 0\n");
-        f.write("console-mode @consoleMode@\n");
+            f.write("editor 0\n")
+        f.write("console-mode @consoleMode@\n")
     os.rename("@efiSysMountPoint@/loader/loader.conf.tmp", "@efiSysMountPoint@/loader/loader.conf")
 
 
@@ -188,8 +189,8 @@ def get_specialisations(profile: Optional[str], generation: int, _: Optional[str
 
 
 def remove_old_entries(gens: List[SystemIdentifier]) -> None:
-    rex_profile = re.compile("^@efiSysMountPoint@/loader/entries/nixos-(.*)-generation-.*\.conf$")
-    rex_generation = re.compile("^@efiSysMountPoint@/loader/entries/nixos.*-generation-([0-9]+)(-specialisation-.*)?\.conf$")
+    rex_profile = re.compile("^@efiSysMountPoint@/loader/entries/nixos-(.*)-generation-.*(+[0-9]*(-[0-9]*)?)?\.conf$")
+    rex_generation = re.compile("^@efiSysMountPoint@/loader/entries/nixos.*-generation-([0-9]+)(-specialisation-.*)?(+[0-9]*(-[0-9]*)?)?\.conf$")
     known_paths = []
     for gen in gens:
         known_paths.append(copy_from_profile(*gen, "kernel", True))
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 1770f0759434d..41c3262333c46 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -26,7 +26,9 @@ let
 
     configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
 
-    inherit (cfg) consoleMode graceful;
+    tries = if cfg.tries == null then 0 else cfg.tries;
+
+    inherit (cfg) consoleMode graceful tries;
 
     inherit (efi) efiSysMountPoint canTouchEfiVariables;
 
@@ -109,6 +111,20 @@ in {
       '';
     };
 
+    tries = mkOption {
+      default = null;
+      example = 3;
+      type = types.nullOr types.int;
+      description = lib.mdDoc ''
+        How often a boot entry is allowed to fail before it is marked as
+        bad by systemd. systemd-boot will decrement this on every boot and
+        systemd jobs will mark entries as good if everything started correctly.
+        See https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/.
+
+        `null` or 0 will disable this feature.
+      '';
+    };
+
     extraInstallCommands = mkOption {
       default = "";
       example = ''
@@ -297,6 +313,13 @@ in {
       })
     ];
 
+    # add units to handle boot counting / assessment
+    boot.initrd.systemd.additionalUpstreamUnits = lib.mkIf (cfg.tries > 0) [
+      "boot-complete.target"
+      "systemd-bless-boot-generator"
+      #"systemd-bless-boot.service"
+    ];
+
     system = {
       build.installBootLoader = finalSystemdBootBuilder;
 
