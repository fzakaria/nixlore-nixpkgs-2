From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: use filtered nixpkgs source
Date: Sat, 03 Dec 2022 10:12:05 +0000
Message-ID: <204178.c1336128020@nixpkgs.nixlore.dev>
In-Reply-To: <204178@nixpkgs.nixlore.dev>
References: <204178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204178#issuecomment-1336128020
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'll even want to propagate the whole flake: `nix.registry.nixpkgs.flake = self;`.

To be honest I don't really understand what your `config.path` does: `../..` and `self.outPath` seem to be equivalent, both in current Nix and in lazy-trees. Am I missing something?

EDIT: I guess `outPath` is a string-with-context currently. Anyway, I'm not sure if this relates to the issue at hand since we want to call `cleanSource` on `../..` in non-flake mode and use `self.outPath` directly in flake mode.
