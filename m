From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make geoip dependency optional
Date: Fri, 26 Mar 2021 12:12:45 +0000
Message-ID: <117585.rc602232576@nixpkgs.nixlore.dev>
In-Reply-To: <117585.rc601769902@nixpkgs.nixlore.dev>
References: <117585@nixpkgs.nixlore.dev> <117585.rc601769902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117585#discussion_r602232576
X-GitHub-Login: 7c6f434c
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

(asking to switch the conventions in an unrelated patch makes sense for coding style rules written down in «Coding conventions» in the manual, and null-overriding will go nowhere without an actual written down decision)
