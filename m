From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Fri, 05 May 2023 07:18:28 +0000
Message-ID: <227914.rc1185771027@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.dc975fd1b614@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.dc975fd1b614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1185771027
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
> @@ -0,0 +1,46 @@
> [...]
> +#
> +# To build:
> +#
> +#   nix-build pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
> +#   => ./result/stage0-posix-$version-$rev-source.nar.xz
> +#
> +
> +{ pkgs ? import ../../../../.. {} }:

Just so people don't cry foul you might want to instead pass the result of this expression (a cleaned-up, all-source-code tarball) as a top-level argument to `minimal-bootstrap` -- like you do for `lib`, `hostPlatform`, and `buildPlatform`.

If you do the same thing for `hex0-seed` and all the other tarballs you can even eliminate use of the Nix builtin fetchers, which would be an added win.  You could wrap them up in a single `src` attrset which becomes the top-level argument.

Anybody who sits down to convince themselves that this does what it says will start by looking at the top-level arguments and auditing those to make sure they count as "source code" (which they do).  Then from that point on it's a closed system with no builtin fetchers or anything like that, so the reviewer can shift gears from looking for loopholes to trying to understand things.
