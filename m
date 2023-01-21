From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.39 -> 2.40
Date: Sat, 21 Jan 2023 12:30:28 +0000
Message-ID: <211126.rc1083284502@nixpkgs.nixlore.dev>
In-Reply-To: <211126.rc1083280699@nixpkgs.nixlore.dev>
References: <211126@nixpkgs.nixlore.dev> <211126.rc1083280699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211126#discussion_r1083284502
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -106,7 +104,15 @@ stdenv.mkDerivation {
> [...]
> +  # Ideally we would like to always install 'lib' into a separate
> +  # target. Unfortunately cross-compiled binutils installs libraries
> +  # across both `$lib/lib/` and `$out/$target/lib` with a reference
> +  # from $out to $lib. Probably a binutils bug: all libraries should go
> +  # to $lib as binutils does not build target libraries. Let's make our
> +  # life slightly simpler by installing everything into $out for
> +  # cross-binutils.
> +  ++ lib.optionals (targetPlatform == hostPlatform) [ "lib" ];

Yeah, I'd like to fix it upstream first as `binutils` does not seem to install any target-specific libraries outside `lib/`. The split between `libbfd.so` and `libsframe.so` locations does not look intentional. Once it's sorted we could bring both cases closer (either by using or not by using target prefixes consistently).

I can understand why FHS system wants to distinguish two `binutils` installs for two different targets in a single prefix. Maybe it's worth fixing as well.
