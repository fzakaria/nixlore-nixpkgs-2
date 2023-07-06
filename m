From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: init at 0.4.3
Date: Thu, 06 Jul 2023 14:43:43 +0000
Message-ID: <238657.rc1254546305@nixpkgs.nixlore.dev>
In-Reply-To: <238657.rc1254534682@nixpkgs.nixlore.dev>
References: <238657@nixpkgs.nixlore.dev> <238657.rc1254534682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238657#discussion_r1254546305
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    "LIBTOOL=${lib.getExe libtool}"
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libtermkey unibilium libtool ];

You're right, @jtojnar, only `libtermkey` and `unibilium` are runtime dependencies.

Fixed as of 933ec09c1724b0c7fb5d0b4bdfbe921a1920391b.
