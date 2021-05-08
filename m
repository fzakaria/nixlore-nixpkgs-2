From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 19:41:07 +0000
Message-ID: <122201.c835485979@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835485979
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ MYPREFIX=f NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1; nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests'
/nix/store/94437yb523wb2sj4g49v6r2cjvya1dbz-nixos-test-driver-fancontrol
/nix/store/9wfrvjhfix0fzjmp2zw2lsw0wr044dzi-nixos-test-driver-fcitx
/nix/store/idfhyz8rkdyivnqprbxjycxhablnrmva-nixos-test-driver-ferm
/nix/store/msr6nlhgx0cvb55sbl9rwyb930gm2095-nixos-test-driver-firefox
/nix/store/x1g3i1vnjfgn34cggbs23sg2c7lwhxpf-nixos-test-driver-firefox
/nix/store/zn8dqqv4gi30qz7lsfc6xnrsqzb45sna-nixos-test-driver-firejail
/nix/store/kcgjirrvv8j423iqhnnv1sii87jg1n5n-nixos-test-driver-firewall
/nix/store/3frn2gddlxxmmvvaddgghd0l6kq1y0k0-nixos-test-driver-fish
/nix/store/3j0lk5cczl7g79i60zw6kr2p339bn7c8-nixos-test-driver-flannel
/nix/store/xnylfrgb1nvpphnb8am899zgy2i6ks1s-nixos-test-driver-fluentd
/nix/store/khckl96vgjkdnkf3v0vjxknc0xxm8aw8-nixos-test-driver-fontconfig-default-fonts
/nix/store/cv5iqi40l02g3cy3yjsgv26nlaz5pycl-nixos-test-driver-freeswitch
/nix/store/kswkxqlpsh32my33ymrzq1w9y5q88xs4-nixos-test-driver-fsck
/nix/store/k2ibva8k8fd88yw47l3wlr7gq71bjjim-nixos-test-driver-ft2-clone
```

(no apparent issues with "f")
