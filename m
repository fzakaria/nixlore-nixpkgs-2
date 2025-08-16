From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Sat, 16 Aug 2025 23:00:41 +0000
Message-ID: <250003.c3193953277@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-3193953277
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `fileSystems."/".options = [ "x-systemd.device-timeout=infinity"];`

Unfortunately this does not work for me on NixOS 25.05. I still get a timeout and panic (`You are in emergency mode ... Press enter to continue`) if the LUKS passphrase for the root is not unlocked within ~90 seconds. My rootfs is RAID 1 via ZFS on LUKS volumes, and I'm using `systemd-boot` for the ability to unlock LUKS via SSH.

I'm trying [the solution outlined in this comment](https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-3179786204), but hitting a wall pretty early on due to the option name not being valid; I don't see an equivalent or something close [in that namespace](https://search.nixos.org/options?channel=25.05&from=0&size=50&sort=relevance&type=packages&query=boot.initrd.systemd).

```
       error: The option `boot.initrd.systemd.settings' does not exist. Definition values:
       - In `/etc/nixos/configuration.nix':
           {
             Manager = {
               DefaultDeviceTimeoutSec = "infinity";
             };
           }
```

Some of my config:

```
  fileSystems."/" =
    { device = "rpool/root";
      fsType = "zfs";
      options = [ "x-systemd.device-timeout=infinity"];
    };

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.initrd.luks.devices = {
    "luks-rpool-0".device = "/dev/disk/by-uuid/UUIDX";
    "luks-rpool-1".device = "/dev/disk/by-uuid/UUIDY";
  };

  boot.initrd = {
    network = {
      ssh = {
        enable = true;
        port = 2222;  # Use a separate port to prevent conflict in your known hosts
        hostKeys = [ "/path/to/host/key" ];
        authorizedKeys = "authorizedKeys";
      };
    };
  };
  boot.initrd.systemd.enable = true;
  boot.initrd.systemd.users.root.shell = "/bin/systemd-tty-ask-password-agent";
  boot.initrd.systemd.network = config.systemd.network;
```

This all works great other than a rootfs timeout being hit if the LUKS passphrase isn't entered in short order. When I'm changing these options it's not taking long to do `nixos-rebuild switch`. It's definitely not building a new `initrd`, and I wonder if that's correct.
