From: =?utf-8?q?Markus_Partheym=C3=BCller?= <markus.partheymueller@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] boot.loader.systemd-boot: add extraInstallCommands option
Date: Fri, 11 Nov 2022 15:23:13 +0000
Message-ID: <200715.patch.b20525573ed6@nixpkgs.nixlore.dev>
In-Reply-To: <200715@nixpkgs.nixlore.dev>
References: <200715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200715/commits/b20525573ed67395aa564112339bf2732f65c1f8
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/systemd-boot/systemd-boot.nix   | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index a9d43d027e01..58b061e9b1d1 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -57,6 +57,11 @@ let
       --disallow-untyped-defs \
       $out
   '';
+
+  finalSystemdBootBuilder = pkgs.writeScript "install-systemd-boot.sh" (''
+    #!${pkgs.runtimeShell}
+    ${checkedSystemdBootBuilder} $@
+  '' + cfg.extraInstallCommands);
 in {
 
   imports =
@@ -99,6 +104,16 @@ in {
       '';
     };
 
+    extraInstallCommands = mkOption {
+      default = "";
+      example = "";
+      type = types.lines;
+      description = ''
+        Additional shell commands inserted in the bootloader installer
+        script after generating menu entries.
+      '';
+    };
+
     consoleMode = mkOption {
       default = "keep";
 
@@ -277,7 +292,7 @@ in {
     ];
 
     system = {
-      build.installBootLoader = checkedSystemdBootBuilder;
+      build.installBootLoader = finalSystemdBootBuilder;
 
       boot.loader.id = "systemd-boot";
 
