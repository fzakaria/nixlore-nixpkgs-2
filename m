From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding `ModuleBuildTiny` to `perlPackages.HTTPDaemon` regressed the cross-compilation of aarch64 iso
Date: Thu, 21 Jul 2022 22:46:27 +0000
Message-ID: <182287.c1192004879@nixpkgs.nixlore.dev>
In-Reply-To: <182287@nixpkgs.nixlore.dev>
References: <182287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182287#issuecomment-1192004879
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at least one way its being pulled in is https://github.com/NixOS/nixpkgs/blob/76ee08a0db43312b351856a8fc795fb60041b0ab/nixos/modules/system/activation/top-level.nix#L127

`NetDBus`

```
$ nix why-depends ".#nixosConfigurations.cross-vm.pkgs.perlPackages.NetDBus" ".#nixosConfigurations.cross-vm.pkgs.perlPackages.ModuleBuildTiny" --derivation --all
/nix/store/ia5rh9cw3jx1phg1flpjinpaqkx7b1ds-perl5.34.1-Net-DBus-1.2.0-aarch64-unknown-linux-gnu.drv
└───/nix/store/8wgy570nx24ccwm82p91dqb1xjzylgma-perl5.34.1-XML-Twig-3.52-aarch64-unknown-linux-gnu.drv
    └───/nix/store/xaxhw68hviz8xdlh34q9dcgwpawpd19q-perl5.34.1-XML-Parser-2.46-aarch64-unknown-linux-gnu.drv
        └───/nix/store/hcd83149x5spvj48wskda158y5cq0swv-perl5.34.1-libwww-perl-6.49-aarch64-unknown-linux-gnu.drv
            └───/nix/store/b34582k94bbh4wflb5y1gzm62i2jahma-perl5.34.1-HTTP-Daemon-6.14-aarch64-unknown-linux-gnu.drv
                └───/nix/store/lshjfyw5mn0kzbfqlhiyn20szyrsxjq4-perl5.34.1-Module-Build-Tiny-0.039-aarch64-unknown-linux-gnu.drv
```
