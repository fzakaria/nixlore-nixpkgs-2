From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] initrd: Only load the minimum in modules-load.d
Date: Wed, 21 Apr 2021 01:45:19 +0000
Message-ID: <120015.patch.1404a51a0c80@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015/commits/1404a51a0c80d8a6d3f68ea5a7540138f7a127df
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 952364d1e55f..da84f52af0bb 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -454,7 +454,7 @@ in
       {
         symlink = "/etc/modules-load.d/nixos.conf";
         object = pkgs.writeText "nixos.conf"
-          (lib.concatStringsSep "\n" (config.boot.initrd.availableKernelModules ++ config.boot.initrd.kernelModules));
+          (lib.concatStringsSep "\n" config.boot.initrd.kernelModules);
       }
       {
         object = "${initrdUdevRules}/lib/udev";
@@ -469,6 +469,12 @@ in
         symlink = "/bin";
         executable = true;
       }
+      # Put it at /sbin too so we don't have to set /proc/sys/kernel/modprobe
+      {
+        object = "${emergencyEnv}/bin/";
+        symlink = "/sbin";
+        executable = true;
+      }
       {
         symlink = "/etc/bashrc";
         object = pkgs.writeShellScript "bashrc" ''
