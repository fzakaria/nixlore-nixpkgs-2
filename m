From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot not installing on unstable
Date: Wed, 15 Feb 2023 18:32:06 +0000
Message-ID: <156121.c1431827489@nixpkgs.nixlore.dev>
In-Reply-To: <156121@nixpkgs.nixlore.dev>
References: <156121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156121#issuecomment-1431827489
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit unsure, this currently breaks our deployment flow.

We generate a configuration nix that contains this:

```
{ ... }:
{
    imports = [ ./hardware-configuration.nix ];
    virtualisation.vmware.guest.enable = true;
    virtualisation.vmware.guest.headless = true;

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    fileSystems."/boot".device = "/dev/disk/by-label/nixcom-boot";
    fileSystems."/boot".fsType = "vfat";
    fileSystems."/".device = "/dev/disk/by-label/nixcom-system";
    fileSystems."/".fsType = "ext4";

    networking.useDHCP = false;
    networking.interfaces.ens32.ipv4.addresses = [ {
        address = "1.2.3.4";
        prefixLength = 27;
    } ];
    networking.defaultGateway = "1.2.3.4";
    networking.nameservers = ["1.1.1.1" "9.9.9.9"];

    services.openssh.enable = true;

    swapDevices =
        [ { device = "/dev/disk/by-label/nixcom-swap"; }
        ];

    security.sudo.wheelNeedsPassword = false;
    nix.trustedUsers = [ "@wheel" ];

    users.mutableUsers = false;

    # Essentially disable root password. Nothing can hash to "!".
    users.users.root.hashedPassword = "!";
    
    users.users."dminuoso".isNormalUser = true;
    users.users."dminuoso".extraGroups = [ "wheel" ];
    users.users."dminuoso".openssh.authorizedKeys.keys = [ ... ];

            
    system.stateVersion = "22.11";
}
```

Then we execute a `nixos-install --no-root-password`, but any subsequent colmena takeover fails with the same errors. The original installer image uses nixos-22.11, and the colmena closure as well.
