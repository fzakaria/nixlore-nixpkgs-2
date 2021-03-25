From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make geoip dependency optional
Date: Thu, 25 Mar 2021 21:55:31 +0000
Message-ID: <117585.rc601864853@nixpkgs.nixlore.dev>
In-Reply-To: <117585.rc601769902@nixpkgs.nixlore.dev>
References: <117585@nixpkgs.nixlore.dev> <117585.rc601769902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117585#discussion_r601864853
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -94,6 +93,8 @@ stdenv.mkDerivation {
>      "--with-perl_modules_path=lib/perl5"
>    ]
>      ++ optional (gd != null) "--with-http_image_filter_module"
> +    ++ optional (geoip != null) "--with-http_geoip_module"
> +    ++ optional (withStream && geoip != null) "--with-stream_geoip_module"

I don't entirely agree with that. While there are no official updates to the legacy GeoIP databases, there are third party providers for recent data in the legacy GeoIP format, which is converted from GeoIP2 data.
Some applications (like nginx, at least officially) don't have support for the new GeoIP2 format yet.

So I think we should keep geoip around for another year until it's support period runs out, and maybe longer if it gets a maintained fork.

`pkgs.geolite-legacy` should be removed though in favor of a module for downloading current data regularly from https://mailfud.org/geoip-legacy/
