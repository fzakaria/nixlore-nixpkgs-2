From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] influxdb: 1.8.10 -> 1.10.0
Date: Thu, 20 Oct 2022 23:25:56 +0000
Message-ID: <196725.rc1001212131@nixpkgs.nixlore.dev>
In-Reply-To: <196725.rc1001137635@nixpkgs.nixlore.dev>
References: <196725@nixpkgs.nixlore.dev> <196725.rc1001137635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196725#discussion_r1001212131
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

Just noticed that make and the makefile isn't even used during the build.
