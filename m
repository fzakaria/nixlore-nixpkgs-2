From: "othercriteria" <othercriteria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 10.0.3 -> 10.1.0
Date: Sat, 26 Aug 2023 17:11:14 +0000
Message-ID: <251138.c1694412870@nixpkgs.nixlore.dev>
In-Reply-To: <251138@nixpkgs.nixlore.dev>
References: <251138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251138#issuecomment-1694412870
X-GitHub-Login: othercriteria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could the `srcStatic` hash be incorrect?

I'm seeing errors when I build:

```
[root@skaia:/etc/nixos]# nixos-rebuild --flake .#skaia switch
building the system configuration...
trace: warning: lib.modules.defaultPriority is deprecated, please use lib.modules.defaultOverridePriority instead.
error: hash mismatch in fixed-output derivation '/nix/store/0qbjg9nh33sizg96g9k92ylgqdvaf4xg-grafana-10.1.0.linux-amd64.tar.gz.drv':
         specified: sha256-lgCSJgFcrZb4ki4/YdVRgXvVBjQrmEoTPf/KficA3sM=
            got:    sha256-QFRahjDyL7BNikK2cCsFLfu4/odDbkCxplf6f7yCezE=
error: 1 dependencies of derivation '/nix/store/pbsi2lsbfvmfbxgwqli7m6n90wm4927n-grafana-10.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lh7fnxz5v85cc13ywhqlxi1y5l4c1np0-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b98z6diipsh8d3j0s0kg1h7zl7ya6mv3-unit-script-grafana-pre-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iczs86v0bszqw749b8svr36npgv0p2a5-unit-script-grafana-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/47ngz71g46ajzfbc3q8vinw1wm384a5k-nixos-system-skaia-23.11.20230825.5690c42.drv' failed to build
```

And when I grab source separately, it also points at the hash being incorrect:

```
$ nix hash to-sri --type sha256 $(nix-prefetch-url https://dl.grafana.com/oss/release/grafana-10.1.0.linux-amd64.tar.gz)
path is '/nix/store/qqj225x5ps5nw1vchjqzgxy5yyj9qbsc-grafana-10.1.0.linux-amd64.tar.gz'
sha256-QFRahjDyL7BNikK2cCsFLfu4/odDbkCxplf6f7yCezE=
```

(Caveat: I barely know what I'm doing!)
