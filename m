From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirtd: adds support for swtpm
Date: Tue, 23 Feb 2021 01:54:23 +0000
Message-ID: <114057.patch.0748406fb132@nixpkgs.nixlore.dev>
In-Reply-To: <114057@nixpkgs.nixlore.dev>
References: <114057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114057/commits/0748406fb132baa8e2e3a8de48bfe9d2a8e4b6fe
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 nixos/modules/virtualisation/libvirtd.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 1d6a9457dde4..a8cfef773d86 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -138,6 +138,21 @@ in {
       '';
     };
 
+    tpmSupport = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Provide tpm support in libvirt
+      '';
+    };
+
+    tpmPackage = mkOption {
+      type = types.package;
+      default = pkgs.swtpm;
+      description = ''
+        swtpm package to use with libvirt.
+      '';
+    };
   };
 
 
@@ -222,7 +237,8 @@ in {
         ] ++ cfg.extraOptions);
 
       path = [ cfg.qemuPackage ] # libvirtd requires qemu-img to manage disk images
-             ++ optional vswitch.enable vswitch.package;
+             ++ optional vswitch.enable vswitch.package
+             ++ optional cfg.tpmSupport cfg.tpmPackage;
 
       serviceConfig = {
         Type = "notify";
