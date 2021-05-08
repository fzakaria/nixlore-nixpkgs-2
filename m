From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 20:48:25 +0000
Message-ID: <122201.c835507039@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835507039
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ MYPREFIX=i NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1; nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests'
[ ... ]
/nix/store/4n8m2q9y2rkzv7v0dlkifqzmz7dnfv07-nixos-test-driver-i3wm
/nix/store/iczgjsiwf01lqpy1hkrcpg39b9ah0br5-nixos-test-driver-icingaweb2
/nix/store/ykdwyg7cvzib5ynkx7lf4iysiwgjlfx8-nixos-test-driver-iftop
/nix/store/h2mcbs9piw1imxzsv3hw607avxjmfb74-nixos-test-driver-ec2-image-contents
/nix/store/nckh64bdy8wf5p690v2d759zhbla071j-nixos-test-driver-incron
/nix/store/j1f86v77228kc08a0gargaqrf1vcm10i-nixos-test-driver-influxdb
/nix/store/qzr1ls0zlicqdpx437r90nff96xpqfsw-nixos-test-driver-initrd-network-openvpn
/nix/store/4zv8d3npygd1vvqnppqw5c5c27sw361j-nixos-test-driver-initrd-network-ssh
/nix/store/y0242a8hbjlgblwpyzwn4f6rklian78s-nixos-test-driver-initrd-network
/nix/store/ymhn6ya2p9zyv62n223238061s6w587n-nixos-test-driver-inspircd
/nix/store/ydrks519pg241m0ivx3a81jlyb9ka0xs-nixos-test-driver-iodine
/nix/store/q8nk64wawpskap5sa1yq6jn5c6nbw4g9-nixos-test-driver-ipfs
/nix/store/br7fk605gz1ja4rz1yakd9r7advjprp5-nixos-test-driver-ipv6
/nix/store/7x3jx60586vqajb6a2kwjm12r1jkdkrr-nixos-test-driver-iscsi
```
(no errors detected for "i")
