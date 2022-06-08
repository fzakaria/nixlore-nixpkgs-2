From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Wed, 08 Jun 2022 11:12:12 +0000
Message-ID: <121015.rc892228995@nixpkgs.nixlore.dev>
In-Reply-To: <121015.patch.b7b86c4f548d@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev> <121015.patch.b7b86c4f548d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#discussion_r892228995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -945,7 +945,70 @@ This runs the strip command on installed binaries and libraries. This removes un
>  
>  ### `patch-shebangs.sh` {#patch-shebangs.sh}
>  
> -This setup hook patches installed scripts to use the full path to the shebang interpreter. A shebang interpreter is the first commented line of a script telling the operating system which program will run the script (e.g `#!/bin/bash`). In Nix, we want an exact path to that interpreter to be used. This often replaces `/bin/sh` with a path in the Nix store.
> +This setup hook patches installed scripts to add Nix store paths to their shebang interpreter as found in the build environment. The [shebang](https://en.wikipedia.org/wiki/Shebang_(Unix)) line tells a Unix-like operating system which interpreter to use to execute the script's contents.
> +
> +::: note
> +The [generic builder][generic-builder] populates `PATH` from inputs of the derivation.

Maybe link to the place that [actually does that](https://github.com/NixOS/nixpkgs/blob/e445607380c539936b07e566899e06b169643992/pkgs/stdenv/generic/setup.sh#L646) instead, since people might click the link and be confused.
