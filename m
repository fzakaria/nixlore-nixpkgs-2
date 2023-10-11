From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pico-sdk is missing tinyusb submodule
Date: Wed, 11 Oct 2023 21:58:45 +0000
Message-ID: <175297.c1758606637@nixpkgs.nixlore.dev>
In-Reply-To: <175297@nixpkgs.nixlore.dev>
References: <175297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175297#issuecomment-1758606637
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have the proper, full pico-sdk available, even if it is excluded from hydra builds over size concerns.  Currently, anyone that wants to actually build software with pico-sdk has to `overrideAttrs` it and change the `src` to add `fetchSubmodules = true;`.  We could rename the current thing `pico-sdk-minimal`.

Here's [a concrete example of how to build a Pico W image with nix/nixpkgs today](https://git.scottworley.com/tattlekey/blob/v0.1.0:/client/default.nix).  I wasn't able to get [muscaln's suggestion above](https://github.com/NixOS/nixpkgs/issues/175297#issuecomment-1179696285) of using `pkgsCross.arm-embedded.buildPackages.gcc` to work.  I resorted to [using `runInLinuxImage` to build with Debian's `gcc-arm-none-eabi`](https://scottworley.com/blog/2023-10-11-Linux-distros-packaging-each-other.html)
