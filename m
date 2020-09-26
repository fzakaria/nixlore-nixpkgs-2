From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: 0.21.25 -> 0.22
Date: Sat, 26 Sep 2020 20:19:31 +0000
Message-ID: <98869.rc495491823@nixpkgs.nixlore.dev>
In-Reply-To: <98869.rc495470679@nixpkgs.nixlore.dev>
References: <98869@nixpkgs.nixlore.dev> <98869.rc495470679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98869#discussion_r495491823
X-GitHub-Login: tobim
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

I created the `featureDependencies` attrset and the related functions in order to make the derivation easier to maintain. Structuring it this way obviates how dependencies are related to features, and makes it easier to spot mistakes. It was only turned into a customization mechanism because of a review request.
I'd be interested if anyone actually uses `mpdWithFeatures`, or `mpd-small` for that matter.
