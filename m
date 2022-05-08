From: "elatov" <elatov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwbuilder: add wayland support
Date: Sun, 08 May 2022 08:01:44 +0000
Message-ID: <171991.c1120370466@nixpkgs.nixlore.dev>
In-Reply-To: <171991@nixpkgs.nixlore.dev>
References: <171991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171991#issuecomment-1120370466
X-GitHub-Login: elatov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anthr76 would you mind letting us know how you are installing/setting up wayland. I ended up creating this config:

```
$ cat /etc/nixos/way.nix 
{ config, pkgs, ... }:

{
  services.xserver = {
    enable = true;
    displayManager.gdm.enable = true;
    displayManager.gdm.wayland = true;
    desktopManager.gnome.enable = true;
  };
  programs.sway.enable = true;
  environment.systemPackages = with pkgs; [
    git
  ];
}
```

Then running:

```
sudo nixos-rebuild switch --upgrade
```

And then following these command to install the new version:

```
export NIXPKGS=/data/nixpkgs
nix-build $NIXPKGS -A fwbuilder
```

And it works for me, even the above flags.
