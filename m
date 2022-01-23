From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `virtualisation.virtualbox.guest.enable` not compatible with custom `services.xserver.videoDrivers`
Date: Sun, 23 Jan 2022 01:21:30 +0000
Message-ID: <156242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156242
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I only do:

```nix
{
  services.xserver.videoDrivers = [ "nvidia" ];
}
```

then I get virtualbox + nvidia:

```
(builtins.getFlake "/data/machine").nixosConfigurations.machine.config.boot.extraModulePackages

[ «derivation /nix/store/pwk8jjvpy75c4jz6n0rfryhq239fb0xf-virtualbox-modules-6.1.30-5.16.2.drv» «derivation /nix/store/s5ikw2nm25rcvvd7pygn56y8kmbwfnfg-nvidia-x11-495.46-5.16.2.drv» ]
```

---

If I enable virtualbox guest additions:

```bash
{
  services.xserver.videoDrivers = [ "nvidia" ];
  virtualisation.virtualbox.guest.enable = true;
}
```

then I get only virtualbox!!! and nvidia does not work anymore on my machine:

```
(builtins.getFlake "/data/machine").nixosConfigurations.machine.config.boot.extraModulePackages

[ «derivation /nix/store/pwk8jjvpy75c4jz6n0rfryhq239fb0xf-virtualbox-modules-6.1.30-5.16.2.drv» «derivation /nix/store/swjxb65shkhvqg18ag803l0ayawpff3y-VirtualBox-GuestAdditions-6.1.30-5.16.2.drv» «derivation /nix/store/swjxb65shkhvqg18ag803l0ayawpff3y-VirtualBox-GuestAdditions-6.1.30-5.16.2.drv» ]
```

this is because virtualbox guest additions is overriding services.xserver.videoDrivers:

https://github.com/NixOS/nixpkgs/blob/fc4148a47fa927319186061aa42633c8aa5777f1/nixos/modules/virtualisation/virtualbox-guest.nix#L71

this is not necessary since by default the lists are merged

workaround:

```bash
{
  services.xserver.videoDrivers = lib.mkOverride 50 [ "nvidia" ];  # same priority as guest additions
  virtualisation.virtualbox.guest.enable = true;
}
```

then I get virtualbox + guest additions + nvidia:

```
[ «derivation /nix/store/pwk8jjvpy75c4jz6n0rfryhq239fb0xf-virtualbox-modules-6.1.30-5.16.2.drv» «derivation /nix/store/swjxb65shkhvqg18ag803l0ayawpff3y-VirtualBox-GuestAdditions-6.1.30-5.16.2.drv» «derivation /nix/store/s5ikw2nm25rcvvd7pygn56y8kmbwfnfg-nvidia-x11-495.46-5.16.2.drv» «derivation /nix/store/swjxb65shkhvqg18ag803l0ayawpff3y-VirtualBox-GuestAdditions-6.1.30-5.16.2.drv» ]
```

Ideally this should work out-of-the box, debugging this kind of behavior is very obscure, and also different configuration options should cohexist

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156242
