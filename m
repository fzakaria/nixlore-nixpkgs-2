From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding `ModuleBuildTiny` to `perlPackages.HTTPDaemon` regressed the cross-compilation of aarch64 iso
Date: Thu, 21 Jul 2022 22:40:32 +0000
Message-ID: <182287.c1192001791@nixpkgs.nixlore.dev>
In-Reply-To: <182287@nixpkgs.nixlore.dev>
References: <182287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182287#issuecomment-1192001791
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix why-depends ".#nixosConfigurations.cross-vm.config.system.build.sdImage" "/nix/store/l3hpy9zxgdasynii3n2zi7hcwawd98pd-perl5.34.1-File-ShareDir-1.118-aarch64-unknown-linux-gnu.drv" --derivation --all
/nix/store/anmi6cx0lbq7g20a082fnkpccywwkigd-nixos-sd-image-22.11.20220721.f09c360-aarch64-linux.img-aarch64-unknown-linux-gnu.drv
└───/nix/store/2zk1f55hbr4f4rgn81lrqs52j0psn290-ext4-fs.img.zst-aarch64-unknown-linux-gnu.drv
    ├───/nix/store/dkvg9ikxz1pdklqp4r8xcj8f2a233vhn-nixos-system-nixos-22.11.20220721.f09c360.drv
    │   └───/nix/store/b0kwn69sswbk3fwf0081fkvq8hq0bvp4-perl-aarch64-unknown-linux-gnu-5.34.1-env.drv
    │       ├───/nix/store/b34582k94bbh4wflb5y1gzm62i2jahma-perl5.34.1-HTTP-Daemon-6.14-aarch64-unknown-linux-gnu.drv
    │       │   └───/nix/store/lshjfyw5mn0kzbfqlhiyn20szyrsxjq4-perl5.34.1-Module-Build-Tiny-0.039-aarch64-unknown-linux-gnu.drv
    │       │       └───/nix/store/l3hpy9zxgdasynii3n2zi7hcwawd98pd-perl5.34.1-File-ShareDir-1.118-aarch64-unknown-linux-gnu.drv
    │       ├───/nix/store/hcd83149x5spvj48wskda158y5cq0swv-perl5.34.1-libwww-perl-6.49-aarch64-unknown-linux-gnu.drv
    │       │   └───/nix/store/b34582k94bbh4wflb5y1gzm62i2jahma-perl5.34.1-HTTP-Daemon-6.14-aarch64-unknown-linux-gnu.drv
    │       ├───/nix/store/xaxhw68hviz8xdlh34q9dcgwpawpd19q-perl5.34.1-XML-Parser-2.46-aarch64-unknown-linux-gnu.drv
    │       │   └───/nix/store/hcd83149x5spvj48wskda158y5cq0swv-perl5.34.1-libwww-perl-6.49-aarch64-unknown-linux-gnu.drv
    │       ├───/nix/store/8wgy570nx24ccwm82p91dqb1xjzylgma-perl5.34.1-XML-Twig-3.52-aarch64-unknown-linux-gnu.drv
    │       │   └───/nix/store/xaxhw68hviz8xdlh34q9dcgwpawpd19q-perl5.34.1-XML-Parser-2.46-aarch64-unknown-linux-gnu.drv
    │       └───/nix/store/ia5rh9cw3jx1phg1flpjinpaqkx7b1ds-perl5.34.1-Net-DBus-1.2.0-aarch64-unknown-linux-gnu.drv
    │           └───/nix/store/8wgy570nx24ccwm82p91dqb1xjzylgma-perl5.34.1-XML-Twig-3.52-aarch64-unknown-linux-gnu.drv
    └───/nix/store/5i38879m31ilfa1jmipdv7wl4s7rpggf-closure-info.drv
        └───/nix/store/dkvg9ikxz1pdklqp4r8xcj8f2a233vhn-nixos-system-nixos-22.11.20220721.f09c360.drv
```
