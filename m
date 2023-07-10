From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pforth: allow cross-compile
Date: Mon, 10 Jul 2023 07:18:49 +0000
Message-ID: <242507.rc1257825192@nixpkgs.nixlore.dev>
In-Reply-To: <242507.rc1257646641@nixpkgs.nixlore.dev>
References: <242507@nixpkgs.nixlore.dev> <242507.rc1257646641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242507#discussion_r1257825192
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pforth/default.nix b/pkgs/development/compilers/pforth/default.nix
> @@ -14,14 +15,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    cd platforms/unix
> +  # We build the dictionary in a cross-compile compatible way.
> +  # For that, we perform steps, that the Makefile would otherwise do.
> +  buildPhase = ''
> +    runHook preBuild
> +    make -C platforms/unix pfdicapp
> +    (cd fth/
> +      ${stdenv.hostPlatform.emulator buildPackages} ../platforms/unix/pforth -i system.fth

In a direct compile scenario ( e.g. on x86_64-linux ) this evaluates to:
```sh
$ nix-instantiate --eval -E "with import <nixpkgs> {}; with stdenv; hostPlatform.emulator buildPackages"
"/nix/store/51sszqz1d9kpx480scb1vllc00kxlx79-bash-5.2-p15/bin/bash -c '\"$@\"' --"
```
In a cross-compile scenario this evaluates to:
```sh
$ nix-instantiate --eval -E "with import <nixpkgs> {}; with pkgsCross.raspberryPi.stdenv; hostPlatform.emulator buildPackages"
"/nix/store/2vpnb8pq7x9fy41fp5v5px4hyw9x3r97-qemu-8.0.2/bin/qemu-arm"
```
This is needed because we need to create this forth dictionary with the machine architecture, that we are compiling to.
