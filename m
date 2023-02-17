From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: Fix avdmanager create avd
Date: Fri, 17 Feb 2023 19:09:43 +0000
Message-ID: <213871.rc1110233457@nixpkgs.nixlore.dev>
In-Reply-To: <213871.rc1110217376@nixpkgs.nixlore.dev>
References: <213871@nixpkgs.nixlore.dev> <213871.rc1110217376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213871#discussion_r1110233457
X-GitHub-Login: hadilq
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

Based on the README file, I'm running it like this
```
nix-build ./default.nix -A androidenv.test-suite.passthru.tests
```
and Ofborg could run them successfully before removing the `alowUnfree = true`! Also I'm getting
```
nix build ".#androidenv.test-suite" --impure --extra-experimental-features nix-command --extra-experimental-features flakes         
error: builder for '/nix/store/2bv22ji2jlcp7py5v6m0r0vg03nn3v14-androidenv-test-suite.drv' failed to produce output path for output 'out' at '/nix/store/2bv22ji2jlcp7py5v6m0r0vg03nn3v14-androidenv-test-suite.drv.chroot/nix/store/0p420m7lrma1xi4p9ja04r8s2v89xifi-androidenv-test-suite'
```
which I have no idea why it fails! I'm searching to find the fix, but it's very odd that it concated two paths! Also what's `androidenv-test-suite.drv.chroot`? Can we stay with the stable versions and fix this problem whenever `flakes` get stable?
