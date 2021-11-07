From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devilutionx: 1.2.1 -> 1.3.0
Date: Sun, 07 Nov 2021 17:04:06 +0000
Message-ID: <144569.rc744287570@nixpkgs.nixlore.dev>
In-Reply-To: <144569.patch.102fe1074562@nixpkgs.nixlore.dev>
References: <144569@nixpkgs.nixlore.dev> <144569.patch.102fe1074562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144569#discussion_r744287570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -1,32 +1,87 @@
> [...]
> +    gettext
> +    smpq # used to build devilutionx.mpq
> +  ];
> +
> +  buildInputs = [
> +    fmt
> +    libpng
> +    (SDL2.override { withStatic = true; })

This should be done in top-level so that every SDL2 used in the package is the same.
