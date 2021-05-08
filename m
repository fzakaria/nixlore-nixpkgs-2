From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 22:55:50 +0000
Message-ID: <122201.c835558624@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835558624
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
swtiching off:
  # hocker-fetchdocker = handleTest ./hocker-fetchdocker {};
  # home-assistant = handleTest ./home-assistant.nix {};
```
both of which look good with regard to linting, "h" succeeds

```console
$ MYPREFIX=h NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1; nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests' --show-trace
[ ... ]
/nix/store/6ppglyakg4xar9mgcn0ihl7ws3wv163x-nixos-test-driver-handbrake
/nix/store/dgr7x46qvplq11gmbx22ajksidkx7jrx-nixos-test-driver-haproxy
/nix/store/60zp0bkw83bs2rcc8vhvcr4rsk5kpzal-nixos-test-driver-hardened
/nix/store/w187li3pm4xhf3bbdpzy5556x93xd5sp-nixos-test-driver-hedgedoc
/nix/store/adkyr1prxl5zg4y003nzagfx51wzmp9a-nixos-test-driver-herbstluftwm
/nix/store/b4dadhsxnr28d2vxq2wgmwp5yi9b8dxv-nixos-test-driver-hibernate
/nix/store/zq2g6rqsykl90s97fwcq0q4asllrcfsb-nixos-test-driver-hitch
/nix/store/7zpsk1hify137lsz5dbng5mcs2fmzcrb-nixos-test-driver-hledger-web
/nix/store/rql6xp5awmbp4h7i77p33nwfqqzir93v-nixos-test-driver-hound
/nix/store/gw5zhdnb4c8z2zwgqa5w91lg5zlb5v43-nixos-test-driver-hub
```
