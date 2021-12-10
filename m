From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: migrating to flakes: `nixos-rebuild switch` can produce a broken system
Date: Fri, 10 Dec 2021 15:59:41 +0000
Message-ID: <142759.c991090383@nixpkgs.nixlore.dev>
In-Reply-To: <142759@nixpkgs.nixlore.dev>
References: <142759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142759#issuecomment-991090383
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know the root cause, but to recover from a broken `nixos-rebuild` script:

1. Change the flake to solve the root cause
1. `nix build .#nixosConfigurations.zeus.config.system.build.toplevel` replacing `zeus` with the name of your system in the flake's `nixosConfigurations`
1. `sudo ./result/activate`
1. the new config is now activate but not permanent
1. `nixos-rebuild switch --flake .#zeus`. If it fails, go back to (1)
1. `rm result` and never use it again
