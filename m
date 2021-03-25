From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make geoip dependency optional
Date: Thu, 25 Mar 2021 19:08:40 +0000
Message-ID: <117585.rc601769902@nixpkgs.nixlore.dev>
In-Reply-To: <117585.patch.496873260ad5@nixpkgs.nixlore.dev>
References: <117585@nixpkgs.nixlore.dev> <117585.patch.496873260ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117585#discussion_r601769902
X-GitHub-Login: SuperSandro2000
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

Please replace this with a boolean flag like enableGeoIP.
