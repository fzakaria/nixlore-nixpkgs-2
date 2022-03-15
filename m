From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: 4.3.1 -> 4.6.1
Date: Tue, 15 Mar 2022 15:03:16 +0000
Message-ID: <164116.rc827081736@nixpkgs.nixlore.dev>
In-Reply-To: <164116.patch.fc49bc19edd8@nixpkgs.nixlore.dev>
References: <164116@nixpkgs.nixlore.dev> <164116.patch.fc49bc19edd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164116#discussion_r827081736
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/powerdns/default.nix b/pkgs/servers/dns/powerdns/default.nix
> @@ -1,44 +1,43 @@
> [...]
> -    boost mysql57.connector-c postgresql lua openldap sqlite protobuf geoip
> -    libyamlcpp libsodium curl unixODBC openssl systemd
> +    boost mariadb-connector-c postgresql lua openldap sqlite protobuf geoip
> +    libyamlcpp libsodium curl unixODBC openssl systemd lmdb tinycdb
> +  ];
> +
> +  configureFlags = [
> +    "--disable-dependency-tracking"

Thanks for refactoring this, but while we're at it, `--disable-dependency-tracking` can be dropped, because stdenv already adds it. As is, it's passed to `configure` twice.
