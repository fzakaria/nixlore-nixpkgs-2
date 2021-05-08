From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 22:43:53 +0000
Message-ID: <122201.c835553641@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835553641
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- except for: https://github.com/NixOS/nixpkgs/issues/122257
- with: https://github.com/xoe-labs/nixpkgs/commit/26b0c2a5578c51a0e014daf79febb8356e5beb11 (please cherry-pick)

```console
$ MYPREFIX=u NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1; nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests' --show-trace
[ ... ]
/nix/store/1r16rvb06nmzfqsfv6giyqgq1i9x4jw2-nixos-test-driver-ucg
/nix/store/v2714kvxqlwq52hsqhza89qw358xl6qb-nixos-test-driver-udisks2
/nix/store/fq63axq30skvx3ffd3s43vf73mwszgci-nixos-test-driver-unbound
/nix/store/7gkidkv91viyddlx2z70snqfm2hkcfkh-nixos-test-driver-upnp
/nix/store/8m5n1sgqq7pgc4vh9lrxjp1i8kvalf3r-nixos-test-driver-usbguard
/nix/store/qrf89q55jbkmkj412gy6b3adrmbb03h8-nixos-test-driver-uwsgi
```
