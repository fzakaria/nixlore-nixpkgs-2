From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [proposal] split up `cudatoolkit` package into its constituent pieces
Date: Thu, 07 Apr 2022 21:47:10 +0000
Message-ID: <163704.c1092242091@nixpkgs.nixlore.dev>
In-Reply-To: <163704@nixpkgs.nixlore.dev>
References: <163704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163704#issuecomment-1092242091
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to keep track of this. This:

> The corresponding nar file is >2GB which https://github.com/NixOS/nixos-org-configurations/issues/207

...is orthogonal to the current PR and will need to be addressed later.

Current status (`./.` refers to the checked out PR):
```bash
❯ nix path-info --impure --expr '(import <nixpkgs-unstable> { config.allowUnfree = true; }).cudatoolkit_11_5' -hs
querying info about missing paths/nix/store/qcf89ad9lgaipyy97mn9fdcimx40zn5g-cudatoolkit-11.5.0    4.0G
nixpkgs on  cudatoolkit-redist [$] via ❄️  impure (nix-shell)
❯ nix path-info --impure --expr '(import ./. { config.allowUnfree = true; }).cudatoolkit' -hs
querying info about missing paths/nix/store/4q5swpzp1qxbid4p02ksxlhi903ng0hv-cudatoolkit-11.5.0    4.0G
```
