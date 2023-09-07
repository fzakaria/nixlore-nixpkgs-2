From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: add soapysdr plugin dependencies
Date: Thu, 07 Sep 2023 04:55:43 +0000
Message-ID: <253708.rc1318081854@nixpkgs.nixlore.dev>
In-Reply-To: <253708.patch.1899c7ffb9b3@nixpkgs.nixlore.dev>
References: <253708@nixpkgs.nixlore.dev> <253708.patch.1899c7ffb9b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253708#discussion_r1318081854
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
> @@ -84,9 +84,7 @@ let
>          at-spi2-core
>        ]}"
>      ]
> -    ++ lib.optionals (extraPackages != []) [
> -      "--prefix" "GRC_BLOCKS_PATH" ":" "${lib.makeSearchPath "share/gnuradio/grc/blocks" extraPackages}"
> -    ]
> +    ++ [ "--prefix" "GRC_BLOCKS_PATH" ":" "${lib.makeSearchPath "share/gnuradio/grc/blocks" (extraPackages ++ [ unwrapped ])}" ]

Thanks for this, makes sense!
