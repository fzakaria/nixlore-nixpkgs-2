From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virt-Manager: Can't use UEFI in QEMU
Date: Fri, 12 Jul 2024 02:10:08 +0000
Message-ID: <115996.c2224296279@nixpkgs.nixlore.dev>
In-Reply-To: <115996@nixpkgs.nixlore.dev>
References: <115996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115996#issuecomment-2224296279
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**tl;dr** Adding `qemu` to my `environment.systemPackages` **and** the following snippet to my nixos config makes everything work - libvirt / virt-manger for both system and user sessions and GNOME Boxes (which itself uses a libvirt user session):

```nix
systemd.tmpfiles.rules =
  let
    firmware =
      pkgs.runCommandLocal "qemu-firmware" { } ''
        mkdir $out
        cp ${pkgs.qemu}/share/qemu/firmware/*.json $out
        substituteInPlace $out/*.json --replace ${pkgs.qemu} /run/current-system/sw
      '';
  in
  [ "L+ /var/lib/qemu/firmware - - - - ${firmware}" ];
```

I don't think the separate `OVMF` package is necessary anymore, nor manually selecting the firmware file - QEMU includes its own UEFI firmwares with [JSON descriptor files](https://that.guru/blog/uefi-secure-boot-in-libvirt/) that libvirt uses to automatically select a compatible firmware. [This comment](https://gitlab.com/libvirt/libvirt/-/blob/66643931e7db08681239c2f74e9ce300d6e291e1/src/qemu/qemu.conf.in#L817-826) suggests that the NixOS way of specifying firmware files with an `nvram` setting in `qemu.conf` is outdated. I think using QEMU's built in firmware / descriptors may be the way forward as GNOME Boxes only supports that mechanism.

The issue is that libvirt doesn't know where to look to find QEMU's firmware descriptor files, so the above configuration expression places them in `/var/lib/qemu/firmware` (after some `/run/current-system` substitutions to avoid locking a vm to a `/nix/store` path). This works because the `libvirt` package [overrides](https://github.com/NixOS/nixpkgs/blob/414875a0490e6fdddbabc1dc99fbde4c9ef77771/pkgs/development/libraries/libvirt/default.nix#L273) its `sysconfdir` for QEMU to be `/var/lib/qemu` instead of `/etc/qemu`. I based it on [this code](https://github.com/NixOS/nixpkgs/blob/cae086d605f9f1b6f911846acd81e4a223899da1/nixos/modules/virtualisation/libvirtd.nix#L527-L533) in the  `libvirtd` module that's doing something similar for `vhost-users`.

Something like this could be incorporated into the `libvirtd` module, thought it's still a bit funky the way it depends on `/run/current-system`. The OVMF options get around this by creating `/run/libvirt/nix-ovmf/` in `libvirtd-config.service`, though this all requires the system `libvirtd` service to be enabled, which may not be the case if only the user session (or GNOME boxes) is used.
