From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: set default logging level to error
Date: Wed, 05 Apr 2023 23:02:50 +0000
Message-ID: <190933.rc1159108091@nixpkgs.nixlore.dev>
In-Reply-To: <190933.patch.e7b08604f388@nixpkgs.nixlore.dev>
References: <190933@nixpkgs.nixlore.dev> <190933.patch.e7b08604f388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190933#discussion_r1159108091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -56,6 +56,8 @@ stdenv.mkDerivation rec {
>        $out/etc/clickhouse-server/config.xml
>      substituteInPlace $out/etc/clickhouse-server/config.xml \
>        --replace "<errorlog>/var/log/clickhouse-server/clickhouse-server.err.log</errorlog>" "<console>1</console>"
> +    substituteInPlace $out/etc/clickhouse-server/config.xml \
> +      --replace "<level>trace</level>" "<level>error</level>"

Why not info or warning?
