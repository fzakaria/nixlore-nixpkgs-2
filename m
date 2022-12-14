From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Wed, 14 Dec 2022 18:12:35 +0000
Message-ID: <188002.rc1048804049@nixpkgs.nixlore.dev>
In-Reply-To: <188002.rc1047829916@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.rc1047829916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r1048804049
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -67,15 +67,14 @@ in
> [...]
>      }; in
> -      pkgs.runCommand "ngx_brotli-src" { } ''
> -        cp -a ${gitsrc} $out
> +      pkgs.runCommand "brotli" { } ''
> +        cp -a ${src'} $out
>          substituteInPlace $out/filter/config \
>            --replace '$ngx_addon_dir/deps/brotli/c' ${lib.getDev pkgs.brotli}
>        '';

Reported here https://github.com/NixOS/nix/issues/7150#issuecomment-1351889450
