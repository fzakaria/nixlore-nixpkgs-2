From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litemdview: init at 0.0.32
Date: Mon, 09 Jan 2023 06:10:38 +0000
Message-ID: <209770.rc1064306436@nixpkgs.nixlore.dev>
In-Reply-To: <209770.patch.a6cb255f9194@nixpkgs.nixlore.dev>
References: <209770@nixpkgs.nixlore.dev> <209770.patch.a6cb255f9194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209770#discussion_r1064306436
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/litemdview/default.nix b/pkgs/applications/graphics/litemdview/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  buildPhase = "
> +    ./bootstrap
> +    ./configure --prefix=$out
> +    make
> +  ";
> +  installPhase = "
> +    make install

You can omit the `installPhase` if `make install` is the sole command to be run.
