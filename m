From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Tue, 11 Jun 2024 19:56:26 +0000
Message-ID: <257525.rc1635409876@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1635409876
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -154,6 +157,9 @@ let
>            poolImported "${pool}" || poolImport "${pool}"  # Try one last time, e.g. to import a degraded pool.
>          fi
>          if poolImported "${pool}"; then

~If the entire zfs pool is encrypted it will ask the password before this check and clevis won't be able to decrypt the pool.~

```
Jun 11 22:42:05 localhost zfs-import-rpool-start[327]: importing ZFS pool "rpool"...
Jun 11 22:42:05 localhost zfs-import-rpool-start[652]: Key load error: Keys must be loaded for encryption root of 'rpool/safe/root' (rpool).
```

I have this config:
```nix
{ config, pkgs, ... }:
{
  boot.initrd.clevis.enable = true;
  boot.initrd.clevis.devices."rpool/safe/root".secretFile = "/etc/initrd/clevis/rpool.jwe";
}
```

The filesystems config is roughly like this:
```nix
{
  fileSystems."/" =
    { device = "rpool/safe/root";
      fsType = "zfs";
    };

  fileSystems."/nix" =
    { device = "rpool/local/nix";
      fsType = "zfs";
    };

  fileSystems."/boot" =
    { device = "/dev/disk/by-uuid/E08C-AFC5";
      fsType = "vfat";
      options = [ "fmask=0022" "dmask=0022" ];
    };
}
```


```
% zfs list -rHo name,keylocation,keystatus -t volume,filesystem rpool
rpool   prompt  available
rpool/local     none    available
rpool/local/nix none    available
rpool/reserved  none    available
rpool/safe      none    available
rpool/safe/root none    available
```

With this config it tries to execute `zfs load-key rpool/safe/root` which fails with `Key load error: Keys must be loaded for encryption root of 'rpool/safe/root' `, but it works if I execute `zfs load-key rpool`:
```
-bash-5.2# zfs load-key rpool/safe/root
Key load error: Keys must be loaded for encryption root of 'rpool/safe/root' (rpool).
-bash-5.2# zfs load-key rpool
Enter passphrase for 'rpool':
```

If I use `boot.initrd.clevis.devices."rpool".secretFile = "/etc/initrd/clevis/rpool.jwe";` it fails to evaluate:
```
       Failed assertions:
       - No filesystem or LUKS device with the name rpool is declared in your configuration.
```

This looks like a module deficiency to me.
