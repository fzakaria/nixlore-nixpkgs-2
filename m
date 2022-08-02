From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests: init systemd-initrd-luks-osk-sdl
Date: Tue, 02 Aug 2022 13:58:52 +0000
Message-ID: <184833.patch.31e5449d2a17@nixpkgs.nixlore.dev>
In-Reply-To: <184833@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833/commits/31e5449d2a1715f8d9168a641e9223f681e6016f
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/systemd-initrd-luks-osk-sdl.nix | 66 +++++++++++++++++++++
 pkgs/tools/misc/osk-sdl/default.nix         |  3 +
 3 files changed, 70 insertions(+)
 create mode 100644 nixos/tests/systemd-initrd-luks-osk-sdl.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4fa102e3fd71..9bc9f4a12049 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -608,6 +608,7 @@ in {
   systemd-initrd-btrfs-raid = handleTest ./systemd-initrd-btrfs-raid.nix {};
   systemd-initrd-luks-fido2 = handleTest ./systemd-initrd-luks-fido2.nix {};
   systemd-initrd-luks-keyfile = handleTest ./systemd-initrd-luks-keyfile.nix {};
+  systemd-initrd-luks-osk-sdl = handleTest ./systemd-initrd-luks-osk-sdl.nix {};
   systemd-initrd-luks-password = handleTest ./systemd-initrd-luks-password.nix {};
   systemd-initrd-luks-tpm2 = handleTest ./systemd-initrd-luks-tpm2.nix {};
   systemd-initrd-modprobe = handleTest ./systemd-initrd-modprobe.nix {};
diff --git a/nixos/tests/systemd-initrd-luks-osk-sdl.nix b/nixos/tests/systemd-initrd-luks-osk-sdl.nix
new file mode 100644
index 000000000000..cc3e23a3e63f
--- /dev/null
+++ b/nixos/tests/systemd-initrd-luks-osk-sdl.nix
@@ -0,0 +1,66 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }: let
+  passphrase = "supersecret";
+in {
+  name = "systemd-initrd-luks-osk-sdl";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ tomfitzhenry ];
+  };
+
+  enableOCR = true;
+
+  nodes.machine = { pkgs, ... }: {
+    virtualisation = {
+      # Make room for GL in the initrd.
+      bootPartitionSize = 250;
+      emptyDiskImages = [ 512 512 ];
+      useBootLoader = true;
+      useEFIBoot = true;
+      qemu.options = [
+        "-vga virtio"
+      ];
+    };
+    boot.loader.systemd-boot.enable = true;
+
+    environment.systemPackages = with pkgs; [ cryptsetup ];
+    boot.initrd = {
+      systemd.enable = true;
+      osk-sdl.enable = true;
+    };
+
+    specialisation.boot-luks.configuration = {
+      boot.initrd.luks.devices = lib.mkVMOverride {
+        # We have two disks and only type one password - key reuse is in place
+        cryptroot.device = "/dev/vdc";
+        cryptroot2.device = "/dev/vdd";
+      };
+      virtualisation.bootDevice = "/dev/mapper/cryptroot";
+    };
+  };
+
+  testScript = ''
+    # Create encrypted volume
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("echo -n ${passphrase} | cryptsetup luksFormat -q --iter-time=1 /dev/vdc -")
+    machine.succeed("echo -n ${passphrase} | cryptsetup luksFormat -q --iter-time=1 /dev/vdd -")
+
+    # Boot from the encrypted disk
+    machine.succeed("bootctl set-default nixos-generation-1-specialisation-boot-luks.conf")
+    machine.succeed("sync")
+    machine.crash()
+
+    # Boot and decrypt the disk
+    machine.start()
+    import time
+    machine.wait_for_text("Enter disk decryption passphrase")
+    machine.screenshot("prompt")
+    for c in "${passphrase}":
+        machine.send_chars(c)
+        time.sleep(1)
+    machine.screenshot("pw")
+    machine.send_chars("\n")
+    machine.wait_for_unit("multi-user.target")
+
+    assert "/dev/mapper/cryptroot on / type ext4" in machine.succeed("mount")
+
+  '';
+})
diff --git a/pkgs/tools/misc/osk-sdl/default.nix b/pkgs/tools/misc/osk-sdl/default.nix
index efb790c42d4e..78177ac6ecc6 100644
--- a/pkgs/tools/misc/osk-sdl/default.nix
+++ b/pkgs/tools/misc/osk-sdl/default.nix
@@ -1,4 +1,5 @@
 { lib
+, nixosTests
 , stdenv
 , cryptsetup
 , dejavu_fonts
@@ -41,6 +42,8 @@ stdenv.mkDerivation rec {
     SDL2_ttf
   ];
 
+  passthru.tests = nixosTests.systemd-initrd-luks-osk-sdl;
+
   meta = with lib; {
     description = "SDL2 On-screen Keyboard";
     homepage = "https://gitlab.com/postmarketOS/osk-sdl";
