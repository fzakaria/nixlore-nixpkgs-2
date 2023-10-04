From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Wed, 04 Oct 2023 12:02:58 +0000
Message-ID: <251527.rc1345683030@nixpkgs.nixlore.dev>
In-Reply-To: <251527.rc1344703736@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.rc1344703736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1345683030
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -121,27 +122,30 @@ buildGoModule rec {
> [...]
> +      finalRoot=$out/share/tinygo
> +
> +      for target in thumbv6m-unknown-unknown-eabi-cortex-m0 thumbv6m-unknown-unknown-eabi-cortex-m0plus thumbv7em-unknown-unknown-eabi-cortex-m4; do
> +        mkdir -p $finalRoot/pkg/$target
> +        for lib in compiler-rt picolibc; do
> +          ${tinygoForBuild} build-library -target=''${target#*eabi-} -o $finalRoot/pkg/$target/$lib $lib
> +        done
>        done

The whole area the comment applies to, so yeah the `build-library` calls, the surrounding loops and the `finalRoot` variable.
