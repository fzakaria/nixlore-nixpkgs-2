From: "mcbeth" <mcbeth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spigot: init at 20200101
Date: Wed, 15 Jul 2020 13:21:58 +0000
Message-ID: <90061.rc455046382@nixpkgs.nixlore.dev>
In-Reply-To: <90061.rc454644936@nixpkgs.nixlore.dev>
References: <90061@nixpkgs.nixlore.dev> <90061.rc454644936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90061#discussion_r455046382
X-GitHub-Login: mcbeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchurl {
> +    url = "https://www.chiark.greenend.org.uk/~sgtatham/spigot/${name}.b1b0b20.tar.gz";
> +    sha256 = "0cf9h6x2n016ngy5qx53kkmgi4v8a3zinmh534j4gafmmzap061s";
> +  };
> +
> +  configureFlags = [ "--with-gmp" ];
> +
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];

I'm assuming it is the buildPackages.stdenv.cc that isn't necessary.  I wish I remember which nix package I played copy-paste monkey for this.
