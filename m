From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: 1.6.1 -> 1.6.4
Date: Mon, 01 Nov 2021 00:15:11 +0000
Message-ID: <141836.rc739897645@nixpkgs.nixlore.dev>
In-Reply-To: <141836.rc735533898@nixpkgs.nixlore.dev>
References: <141836@nixpkgs.nixlore.dev> <141836.rc735533898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141836#discussion_r739897645
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fuzzel/default.nix b/pkgs/applications/misc/fuzzel/default.nix
> @@ -13,29 +13,24 @@
>  , tllist
>  , fcft
>  , enableCairo ? true
> -, enablePNG ? true
> -, enableSVG ? true
> +, withPNGBackend ? "libpng"
> +, withSVGBackend ? "librsvg"

The meson_options upstream have been updated[1] to use a combo type, thus it no longer makes sense to restrict the value to boolean values. The nanorsvg library can now be used for the svg backend, a boolean value makes it impossible to distinguish between building with no svg support and building with the nanorsvg library. Adding additional options corresponding to each choice is possible but I think it unnecessary complicates logic in the configuring phase, especially if dependencies form between options.

I agree an assertion is needed to emulate enum behavior rather than having the option as a freeform string.

[1] - https://codeberg.org/dnkl/fuzzel/commit/282ebce5b26dcd3ad4c29dbecb60b6f0fee5f943
