From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-emoji: 2.028 -> 2.034
Date: Wed, 03 Nov 2021 21:47:17 +0000
Message-ID: <144298.rc742362872@nixpkgs.nixlore.dev>
In-Reply-To: <144298.patch.748543bfd773@nixpkgs.nixlore.dev>
References: <144298@nixpkgs.nixlore.dev> <144298.patch.748543bfd773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144298#discussion_r742362872
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -110,12 +110,12 @@ in
> [...]
>    noto-fonts-emoji = let
> -    version = "2.028";
> +    version = "2.034";
>      emojiPythonEnv =
>        python3.withPackages (p: with p; [ fonttools nototools ]);
>    in stdenv.mkDerivation {
>      pname = "noto-fonts-emoji";
> -    version = builtins.replaceStrings [ "_" ] [ "." ] version;

The last time a version had an underscore in it was 20th Sept 2020 `2020-09-16-unicode13_1` so I guess this can be dropped. But is there any point defining the version in the let section anymore?
