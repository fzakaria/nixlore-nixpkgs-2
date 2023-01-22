From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Sun, 22 Jan 2023 01:46:30 +0000
Message-ID: <211672.rc1083378389@nixpkgs.nixlore.dev>
In-Reply-To: <211672.rc1083370752@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev> <211672.rc1083370752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#discussion_r1083378389
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -24,48 +24,58 @@ let
> [...]
> +        # Chech if limited font set
>        '' + (if _variants == [ ] then ''
> -        install -m444 -Dt $out_ttf archive/unhinted/*/*-${weights}.ttf
> -        install -m444 -Dt $out_ttf archive/hinted/*/*-${weights}.ttf
> -        install -m444 -Dt $out_ttf unhinted/*/*/*-${weights}.ttf
> -        install -m444 -Dt $out_ttf hinted/*/*/*-${weights}.ttf
> +        for folder in $(ls -d fonts/*/); do
> +          if test -d "$folder"unhinted/variable-ttf; then

There are width and wight variables for all the fonts but kde seems to fail in seeing the condensed versions which are controlled by the width variable not sure if this is an issue on the side of kde or if this is an issue with the font.
