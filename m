From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeak: 4.10.2.2614 -> 5.3-19459
Date: Thu, 12 Aug 2021 22:06:15 +0000
Message-ID: <133310.rc688116093@nixpkgs.nixlore.dev>
In-Reply-To: <133310.rc686075788@nixpkgs.nixlore.dev>
References: <133310@nixpkgs.nixlore.dev> <133310.rc686075788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133310#discussion_r688116093
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
> @@ -1,33 +1,195 @@
> [...]
> +, autoconf, automake, autoreconfHook, bash, clang, dos2unix, file, gzip, perl
> +, pkg-config
> +, alsaLib, coreutils, freetype, glib, glibc, gnugrep, libpulseaudio, libtool
> +, libuuid, openssl, pango, xorg
> +, squeakImageVersion ? null, squeakImageHash ? null
> +, squeakSourcesHash ? null, squeakSourcesVersion ? null, squeakVersion ? null
> +, squeakVmVersion ? null, squeakVmVersionRelease ? null
> +, squeakVmCommitHash ? null, squeakVmCommitHashHash ? null

> you could put the "builder" in a separate nix file

How does this allow overrides, though? If I have a `./generic.nix` with an attrset parameter taking these values, returning a `{ lib, stdenv, ... }: stdenv.mkDerivation { ... }` expression, that's most likely not going to be exported at top-level. It would probably be paired with a `./default.nix` that is `import ./generic.nix { squeakVersion = "5.3-19459"; ... }`, and this doesn't address the concerns of overriding the version without having to paste the whole expression source. nixpkgs/lib's module system addresses this sort of customization. `callPackage` doesn't.

I considered doing something with `makeScope`, but that seemed like more of an annoyance than using a few more named arguments.

EDIT: I removed a few of the arguments where you'd probably already be copying & pasting the expression when changing anyways.
