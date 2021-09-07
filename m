From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.displayManager.startx.enable = true; does not work on i686 linux
Date: Tue, 07 Sep 2021 20:58:15 +0000
Message-ID: <136140.c914624820@nixpkgs.nixlore.dev>
In-Reply-To: <136140@nixpkgs.nixlore.dev>
References: <136140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136140#issuecomment-914624820
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

services.xserver.displayManager.startx.enable = true; - des not work on it's own, so
```
{config, pkgs, ...}:
{
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix>
  ];
  services.xserver.displayManager.startx.enable = true;
}

```
is enough to see what it does not work.

but looks like it does not pull x server, so xinit failing at finding X if add just   services.xserver.displayManager.startx.enable = true;

with this:
```
{config, pkgs, ...}:
{
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix>
  ];
  services.xserver.displayManager.startx.enable = true;
  services.xserver.enable = true;
}
```
both problems are in place
![scr](https://user-images.githubusercontent.com/202772/132409932-25e0cc50-a46d-4d0a-aa73-c4149e091b6f.png)
