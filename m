From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/system/boot/systemd: add Ultrablue remote attestation in initrd
Date: Sun, 19 Mar 2023 18:56:53 +0000
Message-ID: <222068.patch.232ddb33f5f5@nixpkgs.nixlore.dev>
In-Reply-To: <222068@nixpkgs.nixlore.dev>
References: <222068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222068/commits/232ddb33f5f574ff3957a56a64909b42a3ae1260
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/system/boot/systemd/ultrablue.nix | 39 +++++++++++++
 nixos/tests/systemd-initrd-luks-ultrablue.nix | 55 +++++++++++++++++++
 3 files changed, 95 insertions(+)
 create mode 100644 nixos/modules/system/boot/systemd/ultrablue.nix
 create mode 100644 nixos/tests/systemd-initrd-luks-ultrablue.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f5daa37bf3cc..dca413ad5f1d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1330,6 +1330,7 @@
   ./system/boot/systemd/user.nix
   ./system/boot/systemd/userdbd.nix
   ./system/boot/systemd/homed.nix
+  ./system/boot/systemd/ultrablue.nix
   ./system/boot/timesyncd.nix
   ./system/boot/tmp.nix
   ./system/boot/uvesafb.nix
diff --git a/nixos/modules/system/boot/systemd/ultrablue.nix b/nixos/modules/system/boot/systemd/ultrablue.nix
new file mode 100644
index 000000000000..0a38b180a335
--- /dev/null
+++ b/nixos/modules/system/boot/systemd/ultrablue.nix
@@ -0,0 +1,39 @@
+{ pkgs, config, lib, ... }:
+
+let
+  cfg = config.boot.initrd.systemd.ultrablue;
+in
+{
+  options.boot.initrd.systemd.ultrablue = {
+    enable = lib.mkEnableOption (lib.mdDoc "the Ultrablue remote attestation server");
+    package = (lib.mkPackageOptionMD pkgs "Ultrablue server package" {
+      default = "ultrablue-server";
+    });
+  };
+  config = lib.mkIf cfg.enable {
+    boot.initrd.systemd = {
+      storePaths = [
+        "${cfg.package}/bin/ultrablue-server"
+        "${pkgs.toybox}/bin/sleep"
+      ];
+
+      services.ultrablue-server = {
+        after = [ "bluetooth.service" ];
+        wants = [ "bluetooth.service" "cryptsetup-pre.target" ];
+        before = [ "cryptsetup.target" ];
+        wantedBy = [ "cryptsetup.target" ];
+
+        unitConfig.DefaultDependencies = false;
+
+        serviceConfig = {
+          Type = "oneshot";
+          # TODO: upstream hack, brrr
+          ExecStartPre = "${pkgs.toybox}/bin/sleep 5";
+          ExecStart = "${cfg.package}/bin/ultrablue-server";
+          TimeoutSec = 60;
+          StandardOutput = "tty";
+        };
+      };
+    };
+  };
+}
diff --git a/nixos/tests/systemd-initrd-luks-ultrablue.nix b/nixos/tests/systemd-initrd-luks-ultrablue.nix
new file mode 100644
index 000000000000..2c31976b52e1
--- /dev/null
+++ b/nixos/tests/systemd-initrd-luks-ultrablue.nix
@@ -0,0 +1,55 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }: let
+
+  keyfile = pkgs.writeText "luks-keyfile" ''
+    MIGHAoGBAJ4rGTSo/ldyjQypd0kuS7k2OSsmQYzMH6TNj3nQ/vIUjDn7fqa3slt2
+    gV6EK3TmTbGc4tzC1v4SWx2m+2Bjdtn4Fs4wiBwn1lbRdC6i5ZYCqasTWIntWn+6
+    FllUkMD5oqjOR/YcboxG8Z3B5sJuvTP9llsF+gnuveWih9dpbBr7AgEC
+  '';
+
+in {
+  name = "systemd-initrd-luks-keyfile-with-ultrablue";
+
+  # This tests that ultrablue does not break boot if bluetooth is unavailable.
+  nodes.machine = { pkgs, ... }: {
+    # Use systemd-boot
+    virtualisation = {
+      emptyDiskImages = [ 512 ];
+      useBootLoader = true;
+      useEFIBoot = true;
+    };
+    boot.loader.systemd-boot.enable = true;
+
+    environment.systemPackages = with pkgs; [ cryptsetup ];
+    boot.initrd.systemd = {
+      enable = true;
+      emergencyAccess = true;
+      ultrablue.enable = true;
+    };
+
+    specialisation.boot-luks.configuration = {
+      boot.initrd.luks.devices = lib.mkVMOverride {
+        cryptroot = {
+          device = "/dev/vdc";
+          keyFile = "/etc/cryptroot.key";
+        };
+      };
+      virtualisation.bootDevice = "/dev/mapper/cryptroot";
+      boot.initrd.secrets."/etc/cryptroot.key" = keyfile;
+    };
+  };
+
+  testScript = ''
+    # Create encrypted volume
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("cryptsetup luksFormat -q --iter-time=1 -d ${keyfile} /dev/vdc")
+
+    # Boot from the encrypted disk
+    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot-luks.conf")
+    machine.succeed("sync")
+    machine.crash()
+
+    # Boot and decrypt the disk
+    machine.wait_for_unit("multi-user.target")
+    assert "/dev/mapper/cryptroot on / type ext4" in machine.succeed("mount")
+  '';
+})
