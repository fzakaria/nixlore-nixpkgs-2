From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: 4.3.1 -> 4.6.1
Date: Mon, 28 Mar 2022 14:48:42 +0000
Message-ID: <164116.rc836517994@nixpkgs.nixlore.dev>
In-Reply-To: <164116.patch.fc49bc19edd8@nixpkgs.nixlore.dev>
References: <164116@nixpkgs.nixlore.dev> <164116.patch.fc49bc19edd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164116#discussion_r836517994
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/powerdns/default.nix b/pkgs/servers/dns/powerdns/default.nix
> @@ -1,44 +1,43 @@
> [...]
> -      --disable-silent-rules
> -      --enable-reproducible
> -      --enable-unit-tests
> -      --enable-systemd
> +    configureFlagsArray+=(
> +      "--with-modules="
> +      "--with-dynmodules=bind geoip gmysql godbc gpgsql gsqlite3 ldap lmdb lua2 pipe remote tinydns"
>      )

I don't understand the reason these two can't be in `configureFlags` could you clarify?
