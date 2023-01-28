From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to resume from hibernate with systemd initrd using btrfs
Date: Sat, 28 Jan 2023 22:08:18 +0000
Message-ID: <213122.c1407498233@nixpkgs.nixlore.dev>
In-Reply-To: <213122@nixpkgs.nixlore.dev>
References: <213122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213122#issuecomment-1407498233
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to replicate the issue using a modified version of the hibernate.nix test file.
```nix
# Test whether hibernation from partition works.

{ system ? builtins.currentSystem
, config ? {}
, pkgs ? import ../.. { inherit system config; }
, systemdStage1 ? false
}:

with import ../lib/testing-python.nix { inherit system pkgs; };

let
  # System configuration of the installed system, which is used for the actual
  # hibernate testing.
  installedConfig = with pkgs.lib; {
    imports = [
      ../modules/testing/test-instrumentation.nix
      ../modules/profiles/qemu-guest.nix
      ../modules/profiles/minimal.nix
    ];

    hardware.enableAllFirmware = mkForce false;
    documentation.nixos.enable = false;
    boot.loader.grub.device = "/dev/vda";

    systemd.services.backdoor.conflicts = [ "sleep.target" ];

    powerManagement.resumeCommands = "systemctl --no-block restart backdoor.service";

    fileSystems."/" = {
      device = "/dev/vda1";
      fsType = "btrfs";
      options = [ "subvol=@" ];
    };
    fileSystems."/swap" = {
      device = "/dev/vda1";
      fsType = "btrfs";
      options = [ "subvol=@swap" ];
    };

    swapDevices = mkOverride 0 [ { device = "/swap/swapfile"; } ];

    boot.kernelParams = [ "resume_offset=140544" ]; # manually received from "btrfs inspect-internal" command below
    boot.resumeDevice = "/dev/vda1"; # must be set even for non-systemd initrd with btrfs swapfile.

    boot.initrd.systemd = mkIf systemdStage1 {
      enable = true;
      emergencyAccess = true;
    };
  };
  installedSystem = (import ../lib/eval-config.nix {
    inherit system;
    modules = [ installedConfig ];
  }).config.system.build.toplevel;
in makeTest {
  name = "hibernate";

  nodes = {
    # System configuration used for installing the installedConfig from above.
    machine = { config, lib, pkgs, ... }: with lib; {
      imports = [
        ../modules/profiles/installation-device.nix
        ../modules/profiles/base.nix
      ];

      nix.settings = {
        substituters = mkForce [];
        hashed-mirrors = null;
        connect-timeout = 1;
      };

      virtualisation.diskSize = 8 * 1024;
      virtualisation.emptyDiskImages = [
        # Small root disk for installer
        512
      ];
      virtualisation.bootDevice = "/dev/vdb";
    };
  };

  # 9P doesn't support reconnection to virtio transport after a hibernation.
  # Therefore, machine just hangs on any Nix store access.
  # To avoid this, we install NixOS onto a temporary disk with everything we need
  # included into the store.

  testScript =
    ''
      def create_named_machine(name):
          machine = create_machine(
              {
                  "qemuFlags": "-cpu max ${
                    if system == "x86_64-linux" then "-m 1024"
                    else "-m 768 -enable-kvm -machine virt,gic-version=host"}",
                  "hdaInterface": "virtio",
                  "hda": "vm-state-machine/machine.qcow2",
                  "name": name,
              }
          )
          driver.machines.append(machine)
          return machine


      # Install NixOS
      machine.start()
      machine.succeed(
          # Partition /dev/vda
          "flock /dev/vda parted --script /dev/vda -- mklabel msdos"
          + " mkpart primary ext2 4096M -1s",
          "udevadm settle",
          "mkfs.btrfs -L nixos /dev/vda1",
          "mount LABEL=nixos /mnt",
          "btrfs subvolume create /mnt/@",
          "btrfs subvolume create /mnt/@swap",
          "umount /mnt",
          "mount -o subvol=@ LABEL=nixos /mnt",
          "mkdir /mnt/swap",
          "mount -o subvol=@swap LABEL=nixos /mnt/swap",
          "truncate -s 0 /mnt/swap/swapfile",
          "chattr +C /mnt/swap/swapfile",
          "dd if=/dev/zero of=/mnt/swap/swapfile bs=1M count=2048",
          "chmod 0600 /mnt/swap/swapfile",
          "mkswap /mnt/swap/swapfile",
          # "btrfs inspect-internal map-swapfile -r /mnt/swap/swapfile | systemd-cat",
          # Install onto /mnt
          "nix-store --load-db < ${pkgs.closureInfo {rootPaths = [installedSystem];}}/registration",
          "nixos-install --root /mnt --system ${installedSystem} --no-root-passwd --no-channel-copy >&2",
      )
      machine.shutdown()

      # Start up
      hibernate = create_named_machine("hibernate")

      # Drop in file that checks if we un-hibernated properly (and not booted fresh)
      hibernate.succeed(
          "mkdir /run/test",
          "mount -t ramfs -o size=1m ramfs /run/test",
          "echo not persisted to disk > /run/test/suspended",
      )

      # Hibernate machine
      hibernate.execute("systemctl hibernate >&2 &", check_return=False)
      hibernate.wait_for_shutdown()

      # Restore machine from hibernation, validate our ramfs file is there.
      resume = create_named_machine("resume")
      resume.start()
      resume.succeed("grep 'not persisted to disk' /run/test/suspended")

      # Ensure we don't restore from hibernation when booting again
      resume.crash()
      resume.wait_for_unit("default.target")
      resume.fail("grep 'not persisted to disk' /run/test/suspended")
    '';

}
```
