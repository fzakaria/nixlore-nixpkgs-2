From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QMK tools update
Date: Fri, 26 Feb 2021 13:00:48 +0000
Message-ID: <109639.c786633792@nixpkgs.nixlore.dev>
In-Reply-To: <109639@nixpkgs.nixlore.dev>
References: <109639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109639#issuecomment-786633792
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bb2020 but in a certain sense QMK Firmware source is a "dependency" for QMK CLI. If someone merely downloads QMK CLI and successfully clones it (and this cloning requires git), the source code still requires GCC and all related paraphernalia.

I see. The problem is, on other platforms, `qmk setup` installs the toolchain globally. This is akin to something like;
`nix-env -iA nixos.pkgsCross.avr.buildPackages.gcc`
`nix-env -iA nixos.pkgsCross.avr.buildPackages.binutils` 
`nix-env -iA nixos.dfu-programmer` etc.

This closure uses required tools as intermediate and does not export them to compile a custom version of QMK. Actually QMK has a [shell.nix](https://github.com/qmk/qmk_firmware/blob/master/shell.nix) to solve this problem. However this one compiles `gcc` from scratch, I presume.

Is it possible to have [a wrapper like this](https://github.com/NixOS/nixpkgs/blob/4e76dff4b469172f6b083543c7686759a5155222/pkgs/tools/security/pass/default.nix#L65 ) for `qmk_cli` to make it find all the dependencies at runtime?
