From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 18:56:55 +0000
Message-ID: <213871.rc1110217376@nixpkgs.nixlore.dev>
In-Reply-To: <213871.patch.a05928d7fed8@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.patch.a05928d7fed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110217376
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/test-suite.nix b/pkgs/development/mobile/androidenv/test-suite.nix
> @@ -1,9 +1,11 @@
> [...]
> -  examples-shell-with-emulator = callPackage ./examples/shell-with-emulator.nix {};
> +  pkgs = import ../../../.. {};
> +
> +  examples-shell = pkgs.callPackage ./examples/shell.nix {};
> +  examples-shell-with-emulator = pkgs.callPackage ./examples/shell-with-emulator.nix {};
>  in
> -stdenv.mkDerivation {
> +pkgs.stdenv.mkDerivation {

```
$ nix build ".#androidenv.test-suite" --impure
this derivation will be built:
  /nix/store/2bv22ji2jlcp7py5v6m0r0vg03nn3v14-androidenv-test-suite.drv
building '/nix/store/2bv22ji2jlcp7py5v6m0r0vg03nn3v14-androidenv-test-suite.drv'...
androidenv-test-suite> unpacking sources
androidenv-test-suite> unpacking source archive /nix/store/yjcmw1b3637kxnb0sy0ysidhga71h2ad-androidenv
androidenv-test-suite> source root is androidenv
androidenv-test-suite> patching sources
androidenv-test-suite> installing
androidenv-test-suite> no Makefile or custom installPhase, doing nothing
androidenv-test-suite> post-installation fixup
error: builder for '/nix/store/2bv22ji2jlcp7py5v6m0r0vg03nn3v14-androidenv-test-suite.drv' failed to produce output path for output 'out' at'/nix/store/2bv22ji2jlcp7py5v6m0r0vg03nn3v14-androidenv-test-suite.drv.chroot/nix/store/0p420m7lrma1xi4p9ja04r8s2v89xifi-androidenv-test-suite'
```
