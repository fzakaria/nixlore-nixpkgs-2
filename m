From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] test pr
Date: Sun, 21 Mar 2021 00:59:55 +0000
Message-ID: <117084.patch.1516a06003b6@nixpkgs.nixlore.dev>
In-Reply-To: <117084@nixpkgs.nixlore.dev>
References: <117084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117084/commits/1516a06003b6e20540eabe37f527ec19bfbf93c8
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../boot/loader/systemd-boot/systemd-boot.nix     | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index ff304f570d35..ce763f51a0d8 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -5,6 +5,8 @@ with lib;
 let
   cfg = config.boot.loader.systemd-boot;
 
+  a = "b";
+
   efi = config.boot.loader.efi;
 
   systemdBootBuilder = pkgs.substituteAll {
@@ -31,9 +33,10 @@ let
     memtest86 = if cfg.memtest86.enable then pkgs.memtest86-efi else "";
   };
 
-  checkedSystemdBootBuilder = pkgs.runCommand "systemd-boot" {
-    nativeBuildInputs = [ pkgs.mypy ];
-  } ''
+  checkedSystemdBootBuilder = pkgs.runCommand "systemd-boot"
+    {
+      nativeBuildInputs = [ pkgs.mypy ];
+    } ''
     install -m755 ${systemdBootBuilder} $out
     mypy \
       --no-implicit-optional \
@@ -41,10 +44,12 @@ let
       --disallow-untyped-defs \
       $out
   '';
-in {
+in
+{
 
   imports =
-    [ (mkRenamedOptionModule [ "boot" "loader" "gummiboot" "enable" ] [ "boot" "loader" "systemd-boot" "enable" ])
+    [
+      (mkRenamedOptionModule [ "boot" "loader" "gummiboot" "enable" ] [ "boot" "loader" "systemd-boot" "enable" ])
     ];
 
   options.boot.loader.systemd-boot = {
