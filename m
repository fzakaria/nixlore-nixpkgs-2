From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts-emoji: Package both color and monochrome variants
Date: Sat, 09 Sep 2023 09:35:20 +0000
Message-ID: <254149.rc1320526424@nixpkgs.nixlore.dev>
In-Reply-To: <254149.patch.e16875bfbd64@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev> <254149.patch.e16875bfbd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149#discussion_r1320526424
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -217,14 +217,64 @@ rec {
> [...]
>  
> +  noto-fonts-monochrome-emoji =
> +    # Metadata fetched from
> +    #  https://www.googleapis.com/webfonts/v1/webfonts?key=${GOOGLE_FONTS_TOKEN}&family=Noto+Emoji
> +    let metadata = with builtins; head (fromJSON (readFile ./noto-emoji.json)).items;
> +
> +    in
> +    stdenvNoCC.mkDerivation rec {

```suggestion
    stdenvNoCC.mkDerivation {
```
