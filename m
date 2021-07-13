From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syslinux fails to build when disabling cache
Date: Tue, 13 Jul 2021 04:13:13 +0000
Message-ID: <130033.c878763120@nixpkgs.nixlore.dev>
In-Reply-To: <130033@nixpkgs.nixlore.dev>
References: <130033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130033#issuecomment-878763120
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr I managed to replicate the issue without content addressibility

```
-bash-4.2$ nix build --offline --refresh .#syslinux
error: hash mismatch in fixed-output derivation '/nix/store/0g9v92jblwv9819z846nf7rsj5yk5xsc-0005-gnu-efi-version-compatibility.patch.drv':
         specified: sha256-hhCVnfbAFWj/R4yh60qsMB87ofW9RznarsByhl6L4tc=
            got:    sha256-+aF5qCRpRRBR227a5tv0/CK98mwX1uRgTgOTMnEcMiY=
error: 1 dependencies of derivation '/nix/store/7vnfbq4czwvcigfym5l0axbwxvf1pf24-syslinux-unstable-20190207.drv' failed to build
```
