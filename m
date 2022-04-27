From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not work with unfree packages (even when they are allowed)
Date: Wed, 27 Apr 2022 03:01:26 +0000
Message-ID: <170463.c1110480425@nixpkgs.nixlore.dev>
In-Reply-To: <170463@nixpkgs.nixlore.dev>
References: <170463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170463#issuecomment-1110480425
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit unclear and perhaps inconvenient but the `nixpkgs.config.allowUnfree` setting only applies to building the system configuration (or any derivation using that nixpkgs probably(?)).

Only options A and/or C apply when using `nix-shell`. Normally ~/.config/nixpkgs/config.nix is an user created configuration file but it looks like you could use home-managers `xdg.configFile.PATH` option [1] to manage it decoratively.

[1] https://nix-community.github.io/home-manager/options.html#opt-nixpkgs.config
