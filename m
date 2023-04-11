From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Tue, 11 Apr 2023 18:45:22 +0000
Message-ID: <211672.rc1163199589@nixpkgs.nixlore.dev>
In-Reply-To: <211672.patch.c347bd62a16b@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev> <211672.patch.c347bd62a16b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#discussion_r1163199589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -24,48 +24,53 @@ let
> [...]
>          for variant in $_variants; do
> -          install -m444 -Dt $out_ttf archive/unhinted/$variant/*-${weights}.ttf
> -          install -m444 -Dt $out_ttf archive/hinted/$variant/*-${weights}.ttf
> -          install -m444 -Dt $out_ttf unhinted/*/$variant/*-${weights}.ttf
> -          install -m444 -Dt $out_ttf hinted/*/$variant/*-${weights}.ttf
> +          if test -d fonts/"$variant"/unhinted/variable-ttf; then
> +            install -m444 -Dt $out_font fonts/"$variant"/unhinted/variable-ttf/*.ttf
> +          elif test -d fonts/"$variant"/unhinted/otf; then

```suggestion
          if [[ -d fonts/"$variant"/unhinted/variable-ttf ]]; then
            install -m444 -Dt $out_font fonts/"$variant"/unhinted/variable-ttf/*.ttf
          elif [[ -d fonts/"$variant"/unhinted/otf ]]; then
```
