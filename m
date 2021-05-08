From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 20:59:17 +0000
Message-ID: <122201.c835511304@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835511304
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ MYPREFIX=k NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1; nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests'
[ ... ]
/nix/store/8whvh81byhg7war8dsv2gb0ap3s9n0dl-nixos-test-driver-k3s
/nix/store/37wk3jx9xf7shrksg0mi4z4q0lxj2vhf-nixos-test-driver-keepalived
/nix/store/6071jcdf6p41njif4nn97763ijgnk933-nixos-test-driver-keepassxc
/nix/store/i2kcb4wj8k6yjxxmfm8219iz4whzwl48-nixos-test-driver-kernel-latest-ath-user-regd
/nix/store/9ljim9ywnf3n5vkgvnwbiqv5v2iqs89w-nixos-test-driver-knot
/nix/store/azwypfwdhxnmww87bdmmk8m1m0znk89g-nixos-test-driver-ksm
```
