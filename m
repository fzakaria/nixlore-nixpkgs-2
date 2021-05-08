From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 22:33:32 +0000
Message-ID: <122201.c835549478@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835549478
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ MYPREFIX=v NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1; nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests' --show-trace
[ ... ]
/nix/store/cdpwck9m5ggdyv4yg0r3c90wk9ywy76y-nixos-test-driver-v2ray
/nix/store/sc39sx0b79fc8w099w407qb6lz33rb7c-nixos-test-driver-vault
/nix/store/xa71irdpz7bwlg7768hbvh77kl557mjp-nixos-test-driver-vault-postgresql
/nix/store/0b1bnshdl8r2dayqd0fbbxj4q54scsm8-nixos-test-driver-victoriametrics
/nix/store/mnfnp9d5629r5ck2l7g0953855mdflfr-nixos-test-driver-vscodium
```
