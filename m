From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: add soapysdr plugin dependencies
Date: Thu, 07 Sep 2023 06:03:17 +0000
Message-ID: <253708.rc1318121034@nixpkgs.nixlore.dev>
In-Reply-To: <253708.rc1318081854@nixpkgs.nixlore.dev>
References: <253708@nixpkgs.nixlore.dev> <253708.rc1318081854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253708#discussion_r1318121034
X-GitHub-Login: wirew0rm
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

Hm, I was a bit surprised, too, since it worked before without it. But when I launch `gnuradio-companion` from a `nix-shell -p gnuradio` I get the error message above... Might of course be some impurity in my environment. This fixed the issue for me and I don't see drastic downsides to it, but if it only affects me and others cannot reproduce the problem i'll have to investigate some more.
