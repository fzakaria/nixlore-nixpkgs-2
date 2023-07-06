From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: init at 0.4.3
Date: Thu, 06 Jul 2023 14:45:52 +0000
Message-ID: <238657.rc1254549249@nixpkgs.nixlore.dev>
In-Reply-To: <238657.rc1254539660@nixpkgs.nixlore.dev>
References: <238657@nixpkgs.nixlore.dev> <238657.rc1254539660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238657#discussion_r1254549249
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

I moved `libtool` to `nativeBuildInputs` as of 933ec09c1724b0c7fb5d0b4bdfbe921a1920391b. Should I also format the dependencies like the commit suggestion?
