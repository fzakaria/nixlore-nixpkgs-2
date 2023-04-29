From: "spietras" <spietras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use custom filesystems inside a virtual machine with bootloader?
Date: Sat, 29 Apr 2023 17:45:43 +0000
Message-ID: <228572.c1528837788@nixpkgs.nixlore.dev>
In-Reply-To: <228572@nixpkgs.nixlore.dev>
References: <228572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228572#issuecomment-1528837788
X-GitHub-Login: spietras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going probably too far, but if I would take a shot at redesigning the whole virtual machine stuff related to a NixOS configuration from an ease-of-use point of view, something like this would probably give users a lot of flexibility:

```nix
{
  outputs = inputs: {
    nixosConfigurations = {
      foo = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        # Target system configuration
        systemModules = [
          (
            # Pass only system configuration as an input
            {config, ...}: {
              # Concerning virtualisation possibilities inside the target system
              virtualisation = {
                docker.enable = true;
              };
            }
          )
        ];

        # Virtual machine variant of the system for outside usage
        vmModules = [
          # You can override the system configuration here
          (
            # Pass both system and vm configurations as inputs
            {
              systemConfig,
              vmConfig,
              ...
            }: {
              networking.hostName = "${systemConfig.networking.hostName}-vm";
            }
          )
          # And you can define virtual machine configuration inside 'vm' attribute
          {
            vm = {
              memorySize = 2048;

              # Each disk image can be created with qemu-img
              # Then parted can be used to create partitions on the image
              # Then we can mount the image inside a temporary virtual machine and run a script to set up the filesystems
              # And finally we can attach the images as virtio drives in qemu for the target virtual machine
              diskImages = [
                # Position in the list is the drive index, so this is /dev/vda (next one would be /dev/vdb)
                {
                  # Options to use in qemu-img create
                  size = "1G";
                  format = "qcow2";
                  options = {
                    preallocation = "full";
                  };

                  # This is the path on the host system
                  # It is persisted between runs
                  # But if the configuration changes, it will be replaced with a new image
                  file = "disk.qcow2";

                  # As in mklabel in parted
                  partitionTable = "gpt";

                  # Each one translates to a mkpart in parted
                  # They will be executed in order so each one gets its own predictable number
                  partitions = [
                    # We know this is /dev/vda1 (and also /dev/disk/by-partlabel/boot since we're using GPT)
                    {
                      name = "boot";
                      filesystem = "fat32";
                      start = "1MB";
                      end = "512MB";
                      flags = ["boot" "esp"];
                    }
                    # And this is /dev/vda2 (and also /dev/disk/by-partlabel/root since we're using GPT)
                    {
                      name = "root";
                      filesystem = "ext4";
                      start = "512MB";
                      end = "100%";
                    }
                  ];
                }
              ];

              # Additionally, make it possible to attach any host drives
              hostDrives = [
                # CD-ROM drive from the host
                {
                  # Translates to -drive file=/dev/cdrom,media=cdrom in qemu
                  file = "/dev/cdrom";
                  media = "cdrom";
                }
              ];

              # Run a script inside a temporary virtual machine to set up the filesystems
              # I guess we can use vmTools.runInLinuxVM for this and attach the disk images as virtio drives (same as the target virtual machine)
              # We could use a more static configuration instead of a script, but it's hard to cover all cases (e.g. ZFS)
              # Using a script we can just run whatever commands we want
              filesystemsSetup = ''
                mkfs.fat -F 32 -n boot /dev/vda1 # or /dev/disk/by-partlabel/boot
                mkfs.ext4 -L root /dev/vda2 # or /dev/disk/by-partlabel/root
              '';

              # I don't know much about bootloaders
              # But I guess this is enough info to install one
              bootDevice = "/dev/vda";
              bootPartition = "/dev/vda1";
            };
          }
        ];
      };
    };
  };
}
```

And then just be able to use this to run the virtual machine:

```
nix run .#nixosConfigurations.foo.vm
```

This is not necessary, but the reason I moved the virtual machine configuration outside of the usual modules is that:
1. Virtual machine configuration is not a part of the system configuration, it's on another layer.
2. So that it's easier to make the virtual machine accessible as `#nixosConfigurations.foo.vm` instead of `#nixosConfigurations.foo.config.system.build.vm` (And I think that should go deeper than just `vm`, why is `system.build` inside a `config`? The word `config` implies you can find static options there which are the input to some process, and what is in `system.build` is obviously an output of that process).

But this would require a lot of changes and I probably overlooked many issues with this approach. But for sure, there needs to be a way to give users more flexibility with partitioning the disk(s).

For now, I just dropped the bootloader and started to use `vmVariant` instead of `vmVariantWithBootLoader`. The system boots directly and I can set up the partitions and filesystems in `initrd`. Can't test the bootloader this way, but it's not that much of a loss for me.
