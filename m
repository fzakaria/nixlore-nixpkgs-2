From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays do not work with pkgsCross
Date: Fri, 26 Mar 2021 21:19:29 +0000
Message-ID: <117726.c808514342@nixpkgs.nixlore.dev>
In-Reply-To: <117726@nixpkgs.nixlore.dev>
References: <117726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117726#issuecomment-808514342
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be with `pkgs.extend` in particular. While this fails:
```
$ nix-build -E 'with ((import ./default.nix {}).extend (import ./overlay.nix)); pkgsCross.aarch64-multiplatform.thing'
error: attribute 'thing' missing, at (string):1:65
(use '--show-trace' to show detailed location information)
```
This works:
```
$ nix-build -E 'with (import ./default.nix {overlays = [(import ./overlay.nix)];}); pkgsCross.aarch64-multiplatform.thing'
...
/nix/store/dpldk940gwlvqkz1j2swvy5i2ih9qgi2-thing-aarch64-unknown-linux-gnu
```
