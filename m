From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts-emoji: Package both color and monochrome variants
Date: Sat, 09 Sep 2023 09:34:16 +0000
Message-ID: <254149.rc1320526165@nixpkgs.nixlore.dev>
In-Reply-To: <254149.patch.e16875bfbd64@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev> <254149.patch.e16875bfbd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149#discussion_r1320526165
X-GitHub-Login: yorickvP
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

- `with lib;` -> `lib.mapAttrsToList` below
- could you lift this out of the derivation to line 231?
- I think the manual alignment will have to go, even though it looks nice
- It may be better transposed, but feel free to ignore:
```nix
{
   "300" = {
        weight = "Light";
        hash = "sha256-AXGLdWebddyJhTKMW/D/6tW8ODcaXrUM96m2hN9wYlg=";
    };
}
````
