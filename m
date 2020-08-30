From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: add support for flakes
Date: Sun, 30 Aug 2020 21:04:14 +0000
Message-ID: <95194.r478231877@nixpkgs.nixlore.dev>
In-Reply-To: <95194@nixpkgs.nixlore.dev>
References: <95194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95194#pullrequestreview-478231877
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thanks a lot for your effort!

* Tested with `tests.installer.simple` and on a local `tmpfs` mounted to `/mnt` and this seems to work fine overall :+1:
* I think that it should be somehow ensured that we're actually using a `nixUnstable` for `nixos-install` in the case of flake support.
* I'd like to have some kind of default behavior in case of flakes (e.g. `nixos-install --flake path:/mnt/etc/nixos#default` as default behavior if `flake.nix` exists).
* `hardware-configuration.nix` imports `<nixpkgs/nixos/modules/installer/scan/not-detected.nix>`. I'm not sure how, but we should somehow take care of this when using flakes.
