From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Wed, 02 Nov 2022 17:38:50 +0000
Message-ID: <133537.rc1012103989@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc1010101275@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc1010101275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r1012103989
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-engine/default.nix b/pkgs/misc/cups/drivers/foomatic-db-engine/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  # they might add or enhance some funcionality:
> +  # cups cups-filters curl netcat-gnu samba wget
> +
> +  nativeBuildInputs = [ autoconf automake file makeWrapper ];
> +  # The following package would be "found"
> +  # by the configure script if available,
> +  # it might improve something in the final package:
> +  # a2ps ghostscript

`./configure` scripts looking up for `file` is a known harmless issue happening with all autotools based software, nothing I'd worry about.

OTH, `foomatic-db-engine`'s README explains what is the usage of the `a2ps` and ghostscript and it seems to me, that they can be used during runtime as filters or something like that. It's not a reason to add them to `nativeBuildInputs`. As for the `buildInputs`, it would have been nice to track down what are the new features gained by adding `cups`, `cups-filter` etc.

If I understand correctly, that most of `foomatic-db-engine`'s purpose is to help build `foomatic-db-ppds`, I trust you that most users will likely use the ppds and that the generated ppds are good. Still, perhaps it'd be best to add these inputs conditionally, defaulting to not adding them; and ideally, explain better in a comment above the `lib.optional` lines what is the feature gained by adding these dependencies. Perhaps permalinks to upstream's README is best.
