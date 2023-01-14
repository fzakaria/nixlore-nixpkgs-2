From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: avoid texinfo dependency during bootstrap
Date: Sat, 14 Jan 2023 03:30:26 +0000
Message-ID: <210132.rc1070208754@nixpkgs.nixlore.dev>
In-Reply-To: <210132.patch.1d5a8a5e43e5@nixpkgs.nixlore.dev>
References: <210132@nixpkgs.nixlore.dev> <210132.patch.1d5a8a5e43e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210132#discussion_r1070208754
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -144,6 +145,20 @@ stdenv.mkDerivation {
>      for i in binutils/Makefile.in gas/Makefile.in ld/Makefile.in gold/Makefile.in; do
>          sed -i "$i" -e 's|ln |ln -s |'
>      done
> +
> +    # autoreconfHook is not included for all targets.
> +    # Call it here explicitly as well.
> +    ${finalAttrs.postAutoreconf}

:heavy_check_mark: it should be okay to run the touch commands twice
