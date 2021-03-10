From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Wed, 10 Mar 2021 23:56:09 +0000
Message-ID: <106599.rc591965852@nixpkgs.nixlore.dev>
In-Reply-To: <106599.patch.fb024f50e555@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.patch.fb024f50e555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r591965852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -60,7 +62,10 @@ let
>          boost
>          log4cpp
>          mpir
> -      ];
> +      ]
> +        # when gr-qtgui is disabled, icu needs to be included, otherwise
> +        # building with boost 1.7x fails
> +        ++ lib.optionals (!(hasFeature "gr-qtgui" features)) [ icu ];

```suggestion
        ++ lib.optionals !(hasFeature "gr-qtgui" features) [ icu ];
```

that should also work.
