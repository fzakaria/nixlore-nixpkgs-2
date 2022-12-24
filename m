From: "fegies" <fegies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clevis needs options for initrd
Date: Sat, 24 Dec 2022 00:28:52 +0000
Message-ID: <121636.c1364421534@nixpkgs.nixlore.dev>
In-Reply-To: <121636@nixpkgs.nixlore.dev>
References: <121636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121636#issuecomment-1364421534
X-GitHub-Login: fegies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your investigation efforts :) 

Regarding automating the versions in your script, you can refer to the package name from the derivation:

```nix
boot.initrd.luks.devices.nixos-root = {
  device = "/dev/disk/by-uuid/${uuid}";
  preOpenCommands = with pkgs; ''
    # what would be a sensible way of automating this? at the very least the versions should not be hard coded
    ln -s ../.. /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-${bash.name}
    ln -s ../.. /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-${clevis.name}
    ln -s ../.. /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-${coreutils.name}

       ...

  '';
};
```

Since clevis binding to the disk did not work for me, I instead opted to just encrypt the keyfile with tang and put it on the boot partition.
I have a complete nixos module that anyone who is interested can take a look at here:
https://github.com/fegies/nix-config/blob/master/src/tang-unlock.nix
