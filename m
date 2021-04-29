From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: module request: virtualisation -- ESXi image, guest support
Date: Thu, 29 Apr 2021 11:59:31 +0000
Message-ID: <94104.c829173958@nixpkgs.nixlore.dev>
In-Reply-To: <94104@nixpkgs.nixlore.dev>
References: <94104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94104#issuecomment-829173958
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am interested in this feature.

I recently had to generate an Image for ESXi image from a flake and went with specifying
```
  imports = [
    (modulesPath + "/virtualisation/vmware-image.nix") {
      vmware.baseImageSize = ...;
    }
  ];
```
in my system configuration and then generating it with
```
nix build .#nixosConfigurations.[system-name].config.system.build.vmwareImage
```

without using `nixos-generators`. (I did not get `nixos-generators` to work on my machine.)

Generating an OVA image would have been a better option for me, because that would have additionally included the hardware configuration, while I only got the disk image.

Right now I would have to import `modulesPath + "/virtualisation/virtualbox-image.nix"` to get `system.build.virtualBoxOVA`, but that image would then have

```
virtualisation.virtualbox.guest.enable = true;
```
and not
```
virtualisation.vmware.guest.enable = true;
```
and it would **still require the changes you mentioned on top of that** to be useful in ESXi, and I would imagine it would be useful to have more conformant images for VMware Workstation as well.

I think ideally `system.build.virtualBoxOVA` and `system.build.vmwareOVA` would both use the code inside `virtualbox-image.nix` to generate the image, but could be configured independently of each other. but I'm not sure.
