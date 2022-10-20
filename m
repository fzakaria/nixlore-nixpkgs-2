From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] influxdb: 1.8.10 -> 1.10.0
Date: Thu, 20 Oct 2022 21:31:48 +0000
Message-ID: <196725.rc1001137635@nixpkgs.nixlore.dev>
In-Reply-To: <196725.patch.c70eefac4ef3@nixpkgs.nixlore.dev>
References: <196725@nixpkgs.nixlore.dev> <196725.patch.c70eefac4ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196725#discussion_r1001137635
X-GitHub-Login: zowoq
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

`'./pkg-config.sh' $src/pkg-config.sh` Aren't these the same file?
