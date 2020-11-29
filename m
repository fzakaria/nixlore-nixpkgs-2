From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages.hevm: unbreak
Date: Sun, 29 Nov 2020 02:35:59 +0000
Message-ID: <105298.rc532133091@nixpkgs.nixlore.dev>
In-Reply-To: <105298.rc532125178@nixpkgs.nixlore.dev>
References: <105298@nixpkgs.nixlore.dev> <105298.rc532125178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105298#discussion_r532133091
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libff/default.nix b/pkgs/development/libraries/libff/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  cmakeFlags = [ "-DWITH_PROCPS=Off" ];
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ boost gmp openssl ];
> +  enableParallelBuilding = true;

Just a question because I'm curious: Why remove this?  It seems like parallel building should be enabled if possible?
