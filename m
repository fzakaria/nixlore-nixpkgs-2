From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Mon, 09 Jan 2023 06:07:42 +0000
Message-ID: <209770.rc1064305412@nixpkgs.nixlore.dev>
In-Reply-To: <209770.patch.a6cb255f9194@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev> <209770.patch.a6cb255f9194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#discussion_r1064305412
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/litemdview/default.nix b/pkgs/applications/graphics/litemdview/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    pkg-config
> +    libtool
> +    cairo
> +  ];
> +
> +  buildPhase = "
> +    ./bootstrap
> +    ./configure --prefix=$out

Not sure what the `./bootstrap` does, though `./configure` is traditionally ran during `configurePhase`, and might already happen by the default phase as provided by `stdenv.mkDerivation`.

Please check the necessity of these being need to be run explicitely and move them to the correct phase.
