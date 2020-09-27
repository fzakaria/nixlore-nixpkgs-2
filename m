From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: 0.21.25 -> 0.22
Date: Sun, 27 Sep 2020 09:46:55 +0000
Message-ID: <98869.rc495553466@nixpkgs.nixlore.dev>
In-Reply-To: <98869.rc495470679@nixpkgs.nixlore.dev>
References: <98869@nixpkgs.nixlore.dev> <98869.rc495470679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98869#discussion_r495553466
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

I personally might have used mpdWithFeatures, if I had the time to setup my dream Nix based sound system :). Currently ARM support (for my Raspberry Pi) is still unsatisfying in Nixpkgs, unfortunately, so I don't use it (I'm using Debian (:sob:) on [BalenaOS](https://balena.io/)).

I'm personally "not afraid" of advanced Nix functions and alike when derivations are composed, I'm only trying to echo review comments I had in the past. Hence I won't make this issue a blocker for the update. Thanks for doing it anyway :).
