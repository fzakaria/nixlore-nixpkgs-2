From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn: init at 4.0.5749
Date: Wed, 25 Nov 2020 19:41:02 +0000
Message-ID: <100531.rc530605158@nixpkgs.nixlore.dev>
In-Reply-To: <100531.patch.e166eb60cd86@nixpkgs.nixlore.dev>
References: <100531@nixpkgs.nixlore.dev> <100531.patch.e166eb60cd86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100531#discussion_r530605158
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pawn/default.nix b/pkgs/development/compilers/pawn/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "4.0.5749";
> +
> +  src = fetchzip {
> +    url = "https://www.compuphase.com/${pname}/${pname}-${version}.zip";
> +    sha256 = "1qj2n0xql2bmgvng7q7xf7113bgi2kqgaq9jp0dmys3nc3vm123f";
> +    stripRoot = false;
> +  };
> +  buildInputs = with pkgs; [ cmake gcc_multi ];

Why not to declare them on function arguments?

Also, `cmake` usually goes in `nativeBuildInputs`.
