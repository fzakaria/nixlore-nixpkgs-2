From: "mcdonc" <mcdonc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 -> 20.09 regression: unable to deploy new (20.09) configuration due to initrd secrets of previous (20.03) configuration
Date: Sat, 02 Jul 2022 16:43:42 +0000
Message-ID: <101462.c1172926129@nixpkgs.nixlore.dev>
In-Reply-To: <101462@nixpkgs.nixlore.dev>
References: <101462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101462#issuecomment-1172926129
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same symptom today with a minor difference:  I wasn't upgrading between versions.

On a relatively-freshly-created 22.05 system,  I attempted to activate remote ZFS boot unlock as described at https://nixos.wiki/wiki/ZFS#Optional_additional_setup_for_encrypted_ZFS .  I couldn't make the networking bits work, so I removed the related config and the host key I generated with ssh-keygen (which I called ``ssh_preboot_key``) , and attempted to rebuild.

Now, although no mention of ``ssh_preboot_key`` exists in my config, each time I rebuild, I get:

    building Nix...
    building the system configuration...
    updating GRUB 2 menu...
    cp: cannot stat '/home/chrism/.nixconfig/thinknix51/ssh_preboot_key': No such file or directory
    failed to create initrd secrets: No such file or directory
    warning: error(s) occurred while switching to the new configuration

I fixed it, with a tip from the above workaround via:

- booting with the installer USB stick
- ``sudo zpool import -f NIXROOT`` (my nix root zpool).
- because my NIXROOT is encrypted, supplying my ZFS encryption passphrase for my nix root zpool via ``sudo zfs load-key NIXROOT``.
- ``sudo mount -t zfs NIXROOT/root /mnt``
- Deleted ``/mnt/nix/store/*append-initrd-secrets*``.
- Reboot back into the affected system.
- Rebuild the config.

When the config was rebuilt:

    building Nix...
    building the system configuration...
    updating GRUB 2 menu...
    Warning: os-prober will be executed to detect other bootable partitions.
    Its output will be used to detect bootable binaries on them and create new boot entries.
    lsblk: /dev/mapper/no*[0-9]: not a block device
    lsblk: /dev/mapper/raid*[0-9]: not a block device
    lsblk: /dev/mapper/disks*[0-9]: not a block device
    Found Windows Boot Manager on /dev/sda3@/efi/Microsoft/Boot/bootmgfw.efi
    removing obsolete file /boot/kernels/1g6k997d1hbfngzh9wzi11fvpwpnr86c-initrd-linux-5.15.46-initrd-secrets
    removing obsolete file /boot/kernels/3xr46yqsv57mfd38sk032dsk7j85j2i8-initrd-linux-5.15.46-initrd-secrets
    activating the configuration...
    setting up /etc...
    reloading user units for chrism...
    setting up tmpfiles

Seems to have worked, although, like the original workaround suggester, I am not sure if my old builds will boot.

EDIT: later during a nixos-rebuild... ``error: opening file '/nix/store/swm5p6yycpx94hx6dflzgi9z701ll596-append-initrd-secrets.drv': No such file or directory`` and cannot continue.  The amateur surgery may have killed the patient :)

EDIT 2: I ended up reinstalling the OS.  I left a note in the Wiki as a kind of warning at https://nixos.wiki/wiki/ZFS#Optional_additional_setup_for_encrypted_ZFS (although I know it's more general than that).
