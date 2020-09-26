From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: 0.21.25 -> 0.22
Date: Sat, 26 Sep 2020 16:13:21 +0000
Message-ID: <98869.rc495471359@nixpkgs.nixlore.dev>
In-Reply-To: <98869.rc495470679@nixpkgs.nixlore.dev>
References: <98869@nixpkgs.nixlore.dev> <98869.rc495470679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98869#discussion_r495471359
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -128,16 +136,15 @@ let
> [...]
>          meson
>          ninja
>          pkg-config
> -        python3Packages.sphinx
> -        doxygen
> -      ];
> +      ]
> +        ++ concatAttrVals features_ nativeFeatureDependencies;

The reason is https://github.com/NixOS/nixpkgs/pull/87940#issuecomment-629645759
