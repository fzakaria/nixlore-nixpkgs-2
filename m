From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2-server: 2.1.1 -> 2.4.0
Date: Mon, 19 Sep 2022 17:29:25 +0000
Message-ID: <191753.rc974504707@nixpkgs.nixlore.dev>
In-Reply-To: <191753.patch.0b0b187d1281@nixpkgs.nixlore.dev>
References: <191753@nixpkgs.nixlore.dev> <191753.patch.0b0b187d1281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191753#discussion_r974504707
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -81,7 +84,7 @@ in buildGoModule {
>          exit 1
>        fi
>  
> -      ui_ver=$(grep influxdata/ui/releases scripts/fetch-ui-assets.sh | ${perl}/bin/perl -pe 's#.*/OSS-([^/]+)/.*#$1#')
> +      ui_ver=$(egrep 'influxdata/ui/releases/.*/sha256.txt' scripts/fetch-ui-assets.sh | ${perl}/bin/perl -pe 's#.*/OSS-([^/]+)/.*#$1#')

`egrep` is being deprecated. Prefer `grep -E`.
