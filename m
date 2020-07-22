From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Wed, 22 Jul 2020 22:14:10 +0000
Message-ID: <89453.c662724313@nixpkgs.nixlore.dev>
In-Reply-To: <89453@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#issuecomment-662724313
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 - Looks like it's tinygo.
```
grep overrideModAttrs pkgs -r
pkgs/development/go-modules/generic/old.nix:, overrideModAttrs ? (_oldAttrs : {})
pkgs/development/go-modules/generic/old.nix:  args = removeAttrs args' [ "overrideModAttrs" "modSha256" "disabled" ];
pkgs/development/go-modules/generic/old.nix:  ) // overrideModAttrs modArgs);
pkgs/development/go-modules/generic/default.nix:, overrideModAttrs ? (_oldAttrs : {})
pkgs/development/go-modules/generic/default.nix:  args = removeAttrs args' [ "overrideModAttrs" "vendorSha256" "disabled" ];
pkgs/development/go-modules/generic/default.nix:  ) // overrideModAttrs modArgs) else "";
pkgs/development/compilers/tinygo/default.nix:  overrideModAttrs = (_: {
```
