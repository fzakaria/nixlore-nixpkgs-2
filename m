From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 21:42:06 +0000
Message-ID: <122201.c835528041@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835528041
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ MYPREFIX=n NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1; nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests'
[ ... ]
/nix/store/f5l1r8zp4xngsl8frgc4zq49gs3616r3-nixos-test-driver-n8n
/nix/store/jkgjlkpf47q79a8djbs3sfm8405mv4g5-nixos-test-driver-nagios
/nix/store/b5xisw99x4nqs159xc6wflbflxhiwyyr-nixos-test-driver-nano
/nix/store/50sz41vi14f0426hyyfz4ql71ii0d3hl-nixos-test-driver-nar-serve
/nix/store/m2r42fyr1llhszwq5aay014033id7zqj-nixos-test-driver-ncdns
/nix/store/528qrw9x4kngfkv7khzg2hrv48zqghhb-nixos-test-driver-ndppd
/nix/store/328v66xshdmv3910k3p5l4kkpac1cxlz-nixos-test-driver-nebula
/nix/store/yhm8lfj0qq7l02cmfn5rdzm9mg0crpmz-nixos-test-driver-neo4j
/nix/store/lkkylsc4chlx6kaf829r057ir61s9kgc-nixos-test-driver-netdata
/nix/store/70gmbi5f0f5nshl9yzwbyyas4fkc36vb-nixos-test-driver-networking-proxy
/nix/store/6qlgkv6qyld7bfkpa0kf179spq2ds4yy-nixos-test-driver-nexus
/nix/store/3pd89czwipl1nravln26xs4n3sb7awxv-nixos-test-driver-nghttpx
/nix/store/ciapyz7s7y2y4b5b0wyi0y4izpziwnrs-nixos-test-driver-nginx
/nix/store/vxyxwzcbadxi6i1g9c48m3wllr142yn5-nixos-test-driver-nginx-auth
/nix/store/9psvypnbldj1924l39raj9ca4368n3k8-nixos-test-driver-nginx-etag
/nix/store/2qb2ixky2r4hf2xjpx9lbpaqdca10678-nixos-test-driver-nginx-pubhtml
/nix/store/x86rmqcrw7nlqlgbc4bh8jygxpblz27b-nixos-test-driver-nginx-sandbox
/nix/store/fxrhwxa0c45chms4sxgaarqbkwlilvj6-nixos-test-driver-nginx-sso
/nix/store/k1wpg22ykz60vq5avvdk205y9d82mnph-nixos-test-driver-nix-ssh-serve
/nix/store/f2zpn6ipif513z2l7bmdmhvmj2vrq5nq-nixos-test-driver-nixos-generate-config
/nix/store/qgnp6vs557fl1zlsl0hai7zfs9hdjipb-nixos-test-driver-nomad
/nix/store/ycdb9f5wk0s6r843sqrbw6i1rh8qz44q-nixos-test-driver-novacomd
/nix/store/27i7c4skzh5q34qx0x6dmacmxzf6b46r-nixos-test-driver-nsd
/nix/store/p03k4x7b3llfp64k7zfqa9b9hp29h4p8-nixos-test-driver-nzbget
/nix/store/i0vxkv7s41imq9ikdhv3jsxdszqji6yn-nixos-test-driver-nzbhydra2
```
