From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixStatic: make relocatable
Date: Fri, 25 Feb 2022 14:29:51 +0000
Message-ID: <161812.c1050901558@nixpkgs.nixlore.dev>
In-Reply-To: <161812@nixpkgs.nixlore.dev>
References: <161812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161812#issuecomment-1050901558
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it's better to do this in the `nix-static` package in the `nix` flake? Because that's what we release.

The majority of changes here seem to fix static packages in nixpkgs, not the nix package itself. So would it the flake not also take advantage of this automatically if it upgrades? If nixpkgs would also have a function pkgsStatic.nix, than the regressions could be checked better and the nix flake would not need to need to pin nixpkgs to outdated and potential insecure versions of nixpkgs: https://github.com/NixOS/nix/blob/master/flake.nix#L4
(which is worrying on its own given that non-nixos installations are relying on those releases)
