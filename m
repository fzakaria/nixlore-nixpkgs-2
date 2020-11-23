From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide libwpe for webkitgtk in Wayland
Date: Mon, 23 Nov 2020 23:35:02 +0000
Message-ID: <103728.rc529065239@nixpkgs.nixlore.dev>
In-Reply-To: <103728.rc523163731@nixpkgs.nixlore.dev>
References: <103728@nixpkgs.nixlore.dev> <103728.rc523163731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103728#discussion_r529065239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwpe/default.nix b/pkgs/development/libraries/libwpe/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchurl {
> +    url = "https://wpewebkit.org/releases/${pname}-${version}.tar.xz";
> +    sha256 = "0h6kh8wy2b370y705pl2vp6vp18dkdsgdxh0243ji2v51kxbg157";
> +  };
> +
> +  buildInputs = [ libxkbcommon libGL libX11 ];
> +
> +  nativeBuildInputs = [ pkgconfig meson ninja ];

Please switch to pkg-config. Normally we first list native and then buildInputs.
