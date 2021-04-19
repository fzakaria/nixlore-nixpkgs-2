From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelnuke: init 2019-05-19
Date: Mon, 19 Apr 2021 08:03:21 +0000
Message-ID: <119709.rc615627252@nixpkgs.nixlore.dev>
In-Reply-To: <119709.patch.881f3f44429e@nixpkgs.nixlore.dev>
References: <119709@nixpkgs.nixlore.dev> <119709.patch.881f3f44429e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119709#discussion_r615627252
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pixelnuke/default.nix b/pkgs/applications/graphics/pixelnuke/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ./pixelnuke $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Pixelflut: Multiplayer canvas";

Doesn't fit [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/b5b66b1c80409e6e86dd9a3623f98edc4ece8020/.github/CONTRIBUTING.md):

> - `meta.description` should:
> …
>   - **Not start with the package name.**

`pixelnuke` is only one of three server implementations in the `pixelflut` repository, so I think I'd also prefer a mention of this in the description.

```suggestion
    description = "Multiplayer canvas (C implementation)";
```
