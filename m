From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 21:02:42 +0000
Message-ID: <122201.c835512615@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835512615
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ MYPREFIX=l NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1; nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests'
[ ... ]
/nix/store/qjrrny1ba20w36jqak5jmra5agrl6rp5-nixos-test-driver-leaps
/nix/store/2jwlxf75iqd1zppj12ikip90yhzsjxsz-nixos-test-driver-lidarr
/nix/store/zldkhk28n8b4mww0df7y3z86vgsw7zkj-nixos-test-driver-lightdm
/nix/store/yksfli2n9awvyny0crlxzykz9jxgiffq-nixos-test-driver-limesurvey
/nix/store/c18m4p3q8y9d3k5a6pj59w7qd7bbrfsq-nixos-test-driver-locate
/nix/store/ac7lk9m2wdjxb39m1bxf2kv760z2lf3z-nixos-test-driver-login
/nix/store/p8zwiqi19465p2jq40kwibm8nw85ciip-nixos-test-driver-loki
/nix/store/0q5rmb28pbgqaka9d5i8xqqmapiw7ak1-nixos-test-driver-unnamed
/nix/store/ba0nz94pa2qvlxli1xc4h5ll5yvbrma0-nixos-test-driver-lsd
/nix/store/xl57pyj98x7jir6xa482w3grmac5lils-nixos-test-driver-lxd
/nix/store/4fnyracah9czj61v89xjfaja5svg9fpa-nixos-test-driver-lxd-nftables
```
