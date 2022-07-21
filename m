From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waydroid Can Break NixOS Including all Previus Generations.
Date: Thu, 21 Jul 2022 16:31:03 +0000
Message-ID: <182279.c1191701009@nixpkgs.nixlore.dev>
In-Reply-To: <182279@nixpkgs.nixlore.dev>
References: <182279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182279#issuecomment-1191701009
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I figured out why I was unable to boot, I am unsure what caused it to break, however. When Waydroid first installs, it adds the following to `hardware-configuration.nix`: 
```
234567891011121314151617  fileSystems."/var/lib/waydroid/rootfs" =
    { device = "/var/lib/waydroid/images/system.img";
      fsType = "ext4";
      options = [ "loop" ];
    };

  fileSystems."/var/lib/waydroid/rootfs/vendor" =
    { device = "/var/lib/waydroid/images/vendor.img";
      fsType = "ext4";
      options = [ "loop" ];
    };

  fileSystems."/var/lib/waydroid/data" =
    { device = "/home/fedx/.local/share/waydroid/data";
      fsType = "none";
      options = [ "bind" ];
    };
```
When I disabled Waydroid those lines remained, but that could be because I am using flakes and my `hardware-configuration.nix` is not located in `/etc/nixos/`. I was able to get my laptop booting by modifying `fstab` directly. 

I am currently wondering if there is something we can restructure to mitigate this issue because this is the first time NixOS has truly broken on me.
