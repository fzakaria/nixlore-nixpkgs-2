From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] influxdb: 1.8.10 -> 1.10.0
Date: Fri, 21 Oct 2022 07:53:35 +0000
Message-ID: <196725.rc1001481766@nixpkgs.nixlore.dev>
In-Reply-To: <196725.rc1001137635@nixpkgs.nixlore.dev>
References: <196725@nixpkgs.nixlore.dev> <196725.rc1001137635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196725#discussion_r1001481766
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb/default.nix b/pkgs/servers/nosql/influxdb/default.nix
> @@ -1,17 +1,81 @@
> [...]
> +
> +  nativeBuildInputs = [ bash pkg-config ];
> +
> +  PKG_CONFIG_PATH = "${flux}/pkgconfig";
> +
> +  prePatch = ''
> +    substituteInPlace Makefile \
> +      --replace './pkg-config.sh' $src/pkg-config.sh

You're absolutely right, I've removed it now.
