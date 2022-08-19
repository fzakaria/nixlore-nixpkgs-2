From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/apeloader: init
Date: Fri, 19 Aug 2022 20:59:05 +0000
Message-ID: <187509.patch.e6b319bc94a3@nixpkgs.nixlore.dev>
In-Reply-To: <187509@nixpkgs.nixlore.dev>
References: <187509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187509/commits/e6b319bc94a32999f667ec72702d2f3127e3710b
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/apeloader.nix          | 23 +++++++++++++++++++
 nixos/tests/apeloader-bin.nix                 | 19 +++++++++++++++
 nixos/tests/apeloader.nix                     | 18 +++++++++++++++
 .../interpreters/apeloader-bin/default.nix    |  6 ++++-
 .../interpreters/apeloader/default.nix        |  6 ++++-
 6 files changed, 71 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/programs/apeloader.nix
 create mode 100644 nixos/tests/apeloader-bin.nix
 create mode 100644 nixos/tests/apeloader.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 998919f2a43a..9d2ebd5ff361 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -126,6 +126,7 @@
   ./programs/_1password.nix
   ./programs/_1password-gui.nix
   ./programs/adb.nix
+  ./programs/apeloader.nix
   ./programs/appgate-sdp.nix
   ./programs/atop.nix
   ./programs/ausweisapp.nix
diff --git a/nixos/modules/programs/apeloader.nix b/nixos/modules/programs/apeloader.nix
new file mode 100644
index 000000000000..82b2c0e3cc26
--- /dev/null
+++ b/nixos/modules/programs/apeloader.nix
@@ -0,0 +1,23 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.programs.apeloader;
+in
+{
+  options.programs.apeloader.enable = lib.mkEnableOption
+    "support for Actually Portable Executable binaries";
+  options.programs.apeloader.package = lib.mkOption {
+    description = "The apeloader package";
+    type = lib.types.package;
+    default = pkgs.apeloader;
+    defaultText = lib.literalExpression "pkgs.apeloader";
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot.binfmt.registrations.APE = {
+      recognitionType = "magic";
+      magicOrExtension = "MZqFpD";
+      interpreter = "${cfg.package}/bin/ape";
+    };
+  };
+}
diff --git a/nixos/tests/apeloader-bin.nix b/nixos/tests/apeloader-bin.nix
new file mode 100644
index 000000000000..f53dd26923de
--- /dev/null
+++ b/nixos/tests/apeloader-bin.nix
@@ -0,0 +1,19 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "apeloader";
+  meta = with pkgs.lib; {
+    maintainers = with maintainers; [ lourkeur ];
+  };
+
+  nodes.machine = {
+    programs.apeloader.enable = true;
+    programs.apeloader.package = pkgs.apeloader-bin;
+  };
+
+  testScript = ''
+    machine.succeed("""
+      # strace does `exec` directly with no support for scripts
+      # hence it fails when apeloader is not enabled.
+      strace ${pkgs.cosmopolitan.dist}/build/bootstrap/echo.com Hello world!
+    """)
+  '';
+})
diff --git a/nixos/tests/apeloader.nix b/nixos/tests/apeloader.nix
new file mode 100644
index 000000000000..1a3a39aa6382
--- /dev/null
+++ b/nixos/tests/apeloader.nix
@@ -0,0 +1,18 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "apeloader";
+  meta = with pkgs.lib; {
+    maintainers = with maintainers; [ lourkeur ];
+  };
+
+  nodes.machine = {
+    programs.apeloader.enable = true;
+  };
+
+  testScript = ''
+    machine.succeed("""
+      # strace does `exec` directly with no support for scripts
+      # hence it fails when apeloader is not enabled.
+      strace ${pkgs.cosmopolitan.dist}/build/bootstrap/echo.com Hello world!
+    """)
+  '';
+})
diff --git a/pkgs/development/interpreters/apeloader-bin/default.nix b/pkgs/development/interpreters/apeloader-bin/default.nix
index 0a6e026ea7af..9ff438e4be1b 100644
--- a/pkgs/development/interpreters/apeloader-bin/default.nix
+++ b/pkgs/development/interpreters/apeloader-bin/default.nix
@@ -1,4 +1,4 @@
-{ stdenvNoCC, lib, fetchurl, cosmopolitan }:
+{ stdenvNoCC, lib, fetchurl, cosmopolitan, nixosTests }:
 
 stdenvNoCC.mkDerivation {
   pname = "apeloader-bin";
@@ -25,6 +25,10 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) apeloader;
+  };
+
   meta = with lib; {
     homepage = "https://justine.lol/apeloader/";
     description = "interpreter for Cosmopolitan C programs";
diff --git a/pkgs/development/interpreters/apeloader/default.nix b/pkgs/development/interpreters/apeloader/default.nix
index 339da80e7a66..d1cc26f7a99b 100644
--- a/pkgs/development/interpreters/apeloader/default.nix
+++ b/pkgs/development/interpreters/apeloader/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, cosmopolitan }:
+{ lib, stdenv, cosmopolitan, nixosTests }:
 
 stdenv.mkDerivation {
   pname = "apeloader";
@@ -24,6 +24,10 @@ stdenv.mkDerivation {
     $out/bin/ape build/bootstrap/echo.com Hello world!
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) apeloader;
+  };
+
   meta = with lib; {
     homepage = "https://justine.lol/apeloader/";
     description = "interpreter for Cosmopolitan C programs";
