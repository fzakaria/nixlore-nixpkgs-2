From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option does not support flakes
Date: Sat, 30 Sep 2023 17:21:21 +0000
Message-ID: <97855.c1741818344@nixpkgs.nixlore.dev>
In-Reply-To: <97855@nixpkgs.nixlore.dev>
References: <97855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97855#issuecomment-1741818344
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those stumbling on this, I found a workaround:
`nix eval /etc/nixos#nixosConfigurations.$(hostname).config.nix.nixPath`

Also, it's possible to set your `NIX_PATH` to your flake with
```nix
nix.registry = lib.mapAttrs (_: value: { flake = value; }) inputs; # nix.generateRegistryFromInputs in flake-utils-plus

nix.nixPath = lib.mapAttrsToList (key: value: "${key}=${value.to.path}") config.nix.registry; # nix.generateNixPathFromInputs in flake-utils-plus # nix.nixPath is not available in HM
# or in HM
home.sessionVariables.NIX_PATH = (lib.concatStringsSep ":" (lib.mapAttrsToList (name: path: "${name}=${path.to.path}") config.nix.registry));
```
