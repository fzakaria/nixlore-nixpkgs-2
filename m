From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: 1.6.1 -> 1.6.4
Date: Mon, 01 Nov 2021 01:30:29 +0000
Message-ID: <141836.rc739910095@nixpkgs.nixlore.dev>
In-Reply-To: <141836.rc735533898@nixpkgs.nixlore.dev>
References: <141836@nixpkgs.nixlore.dev> <141836.rc735533898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141836#discussion_r739910095
X-GitHub-Login: SuperSandro2000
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

Usually these options are modeled after what is supported in nixpkgs and as long as there is only one possible value I personally wouldn't have changed it. I think if you want to more options that is fine but not required and I don't see the usecase for it right now. But I think the assert is needed here to prevent easy preventable errors.
