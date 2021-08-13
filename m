From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Fri, 13 Aug 2021 15:13:38 +0000
Message-ID: <121015.rc688590410@nixpkgs.nixlore.dev>
In-Reply-To: <121015.patch.b7b86c4f548d@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev> <121015.patch.b7b86c4f548d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#discussion_r688590410
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -909,7 +909,35 @@ This runs the strip command on installed binaries and libraries. This removes un
>  
>  ### `patch-shebangs.sh` {#patch-shebangs.sh}
>  
> -This setup hook patches installed scripts to use the full path to the shebang interpreter. A shebang interpreter is the first commented line of a script telling the operating system which program will run the script (e.g `#!/bin/bash`). In Nix, we want an exact path to that interpreter to be used. This often replaces `/bin/sh` with a path in the Nix store.
> +This setup hook patches installed scripts to use Nix store paths to their shebang interpreter as found in the build environment's `PATH`. The [shebang](https://en.wikipedia.org/wiki/Shebang_(Unix)) line tells a Unix-like operating system what interpreter to use to execute the script's contents.
> +
> +::: note
> +The [generic builder](https://github.com/NixOS/nixpkgs/blob/6ba632c2a442082f353bf2d7028fda11a888d099/pkgs/stdenv/generic/builder.sh) populates `PATH` from inputs of the derivation.

```suggestion
The [generic builder](https://github.com/NixOS/nixpkgs/blob/release-21.05/pkgs/stdenv/generic/builder.sh) populates `PATH` from inputs of the derivation.
```
