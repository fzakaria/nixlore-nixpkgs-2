From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] davinci-resolve: 18.5.1 -> 18.6.2; add studio variant; various improvements
Date: Sat, 30 Sep 2023 18:45:20 +0000
Message-ID: <255577.rc1341997122@nixpkgs.nixlore.dev>
In-Reply-To: <255577.patch.f1361c508956@nixpkgs.nixlore.dev>
References: <255577@nixpkgs.nixlore.dev> <255577.patch.f1361c508956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255577#discussion_r1341997122
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -47,19 +50,24 @@ let
> [...]
>  
>            # Get linux.downloadId from HTTP response on https://www.blackmagicdesign.com/products/davinciresolve
> -          DOWNLOADID = "defc1c6789b7475b9ee4a42daf9ba61d";
>            REFERID = "263d62f31cbb49e0868005059abcb0c9";
> -          SITEURL = "https://www.blackmagicdesign.com/api/register/us/download/${DOWNLOADID}";
> +          DOWNLOADSURL = "https://www.blackmagicdesign.com/api/support/us/downloads.json";
> +          SITEURL = "https://www.blackmagicdesign.com/api/register/us/download";
> +          PRODUCT = "DaVinci Resolve${if studioVariant then " Studio" else ""}";

Same here, `lib.optionalString`
