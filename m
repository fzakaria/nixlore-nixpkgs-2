From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU Firefox Wayland [GFX1-]: No GPUs detected via PCI [GFX1-]: glxtest: process failed (received signal 11)
Date: Tue, 06 Jun 2023 23:05:35 +0000
Message-ID: <202454.c1579576063@nixpkgs.nixlore.dev>
In-Reply-To: <202454@nixpkgs.nixlore.dev>
References: <202454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202454#issuecomment-1579576063
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, for me at least, using that commit does not fix it. What is odd is that my system doesn't seem to depend on `egl-wayland` at all:

```console
tlater ~/.local/src/dotfiles $ nix why-depends --inputs-from .# /run/current-system nixpkgs-unstable#egl-wayland         
warning: Git tree '/home/tlater/.local/src/dotfiles' is dirty
'/nix/store/x2c3f7brlxvr9amc4bmlyp6qg1zf6597-nixos-system-yui-23.05.20230601.f0ba823' does not depend on 'flake:nixpkgs-unstable#egl-wayland'
tlater ~/.local/src/dotfiles $ nix why-depends --inputs-from .# /run/current-system nixpkgs#egl-wayland 
warning: Git tree '/home/tlater/.local/src/dotfiles' is dirty
this path will be fetched (0.03 MiB download, 0.10 MiB unpacked):
  /nix/store/i1ws5zhkyhb6f1n6z01zlbrvb7g4gc2j-egl-wayland-1.1.11
'/nix/store/x2c3f7brlxvr9amc4bmlyp6qg1zf6597-nixos-system-yui-23.05.20230601.f0ba823' does not depend on 'flake:nixpkgs#egl-wayland'
```

I don't know what caused the mass-rebuilds I saw previously, and egl-wayland definitely was in my `/nix/store` until I  tried overriding it. Either way, Firefox is running and egl-wayland is definitely not part of my system.

Is this something annoying like a missing dependency, or do we build Firefox with an old backend or somesuch?
