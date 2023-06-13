From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/argonone: init
Date: Tue, 13 Jun 2023 13:40:26 +0000
Message-ID: <167907.c1589343354@nixpkgs.nixlore.dev>
In-Reply-To: <167907@nixpkgs.nixlore.dev>
References: <167907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167907#issuecomment-1589343354
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where would I put the import - is it configuration.nix (that I load as a module for my nixos system)? How do I make it available there?

You can either:
- Add `nixos-hardware.nixosModules.raspberry-pi-4` directly on the nixosConfiguration call in your flake ([`modules` attribute](https://github.com/gshpychka/dotfiles-nix/blob/main/flake.nix#L94))
- Add `inputs` to your [configuration's arguments](https://github.com/gshpychka/dotfiles-nix/blob/main/machines/harbor/configuration.nix#L1), then add `inputs.nixos-hardware.nixosModules.raspberry-pi-4` to [your config's `imports` attribute](https://github.com/gshpychka/dotfiles-nix/blob/main/machines/harbor/configuration.nix#L14).

Both should have the same effect.
