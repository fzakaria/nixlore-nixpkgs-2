From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild overrides configuration.nix with weird XML 404 garbage
Date: Wed, 25 Jan 2023 13:58:11 +0000
Message-ID: <212614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212614
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I run `sudo nixos-rebuild switch` or `sudo nixos-rebuild test`, my `/etc/nixos/configuration.nix` gets completely overridden with the following content:
```
<?xml version="1.0" encoding="iso-8859-1"?>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
                 "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml" xml:lang="en" lang="en">
 <head>
  <title>404 - Not Found</title>
 </head>
 <body>
  <h1>404 - Not Found</h1>
 </body>
</html>
```
### Steps To Reproduce

Two main things that are probably important:
- I'm running on Amazon AWS machine.
- I'm pinning nixpkgs

My `configuration.nix`:
```
{ config, pkgs, lib, ... }:

let
  nixpkgs = import ../nixpkgs.nix;
in {
  imports = [
    <nixpkgs/nixos/modules/virtualisation/amazon-image.nix>
  ];

  # A workaround:
  # https://github.com/NixOS/nixpkgs/issues/62824#issuecomment-516369379
  boot.loader.grub.device = lib.mkForce "/dev/nvme0n1";

  ec2 = {
    hvm = true;
    efi = false;
  };

  system.stateVersion = "18.09";  # NOTE: Never edit this!

  # Put the pinned nixpkgs under /etc/nixpkgs so we can point to /etc/nixpkgs
  # and it'll update where it points to.
  environment.etc = {
    nixpkgs = {
      source = nixpkgs;
    };
  };

  networking.firewall.enable = true;

  security.sudo.wheelNeedsPassword = false;

  services.openssh = {
    enable = true;
    openFirewall = true;
    passwordAuthentication = false;
  };

  users = { ...... };

  environment.systemPackages = with pkgs; [
    vim
    git
  ];
}
```
And the file `../nixpkgs.nix` that is imported:
```
builtins.fetchTarball {
  name = "my-nixpkgs";
  # nixos-unstable branch Jan 10, 2023
  url = "https://github.com/NixOS/nixpkgs/archive/c07552f6f7d4eead7806645ec03f7f1eb71ba6bd.tar.gz";
  sha256 = "sha256:1lw6wa6akj16ia6jjqb9dhq0yx6rkxzzqsb2bjh3r3f7s138bl0q";
}
```
Then, run `sudo nixos-rebuild switch`

### Expected behavior

I've had this kind of setup for a few years now and it has worked. After I changed the pinned `nixpkgs`, it broke.

### Screenshots

### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos-19.09pre174426.acbdaa569f4"`
 - channels(arttu): `""`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212614
