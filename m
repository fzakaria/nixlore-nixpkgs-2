From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts-emoji: Package both color and monochrome variants
Date: Sat, 09 Sep 2023 10:08:07 +0000
Message-ID: <254149.rc1320531250@nixpkgs.nixlore.dev>
In-Reply-To: <254149.rc1320526165@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev> <254149.rc1320526165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149#discussion_r1320531250
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -217,14 +217,64 @@ rec {
> [...]
> +    in
> +    stdenvNoCC.mkDerivation rec {
> +      pname = "noto-fonts-monochrome-emoji";
> +      version = "unstable-${metadata.lastModified}";
> +      preferLocalBuild = true;
> +
> +      dontUnpack = true;
> +      srcs = with lib; let

> * `with lib;` -> `lib.mapAttrsToList` below

Thanks, I missed that after I refactored away all other uses of `lib`. :+1: 

> * could you lift this out of the derivation to line 231?

I don't think I understand what you mean: `srcs` is a parameter of `mkDerivation`, so I assume you are referring to a specific part of it?

> * I think the manual alignment will have to go, even though it looks nice

I can change it, but could you explain why?
I'd assume if there's a consensus on `nixpkgs`' code style, it would be documented in `CONTRIBUTING.md` and checked in CI.

> * It may be better transposed, but feel free to ignore:
> ```nix
> {
>    "300" = {
>         weight = "Light";
>         hash = "sha256-AXGLdWebddyJhTKMW/D/6tW8ODcaXrUM96m2hN9wYlg=";
>     };
> }
> ```

I wanted to keep the “permanent” data separate from the file hashes, as it will make scripting the hash updates easier.
