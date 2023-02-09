From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volantes-cursors: init at 2022-08-27
Date: Thu, 09 Feb 2023 18:15:34 +0000
Message-ID: <210309.rc1101856345@nixpkgs.nixlore.dev>
In-Reply-To: <210309.patch.2c790c27f6a5@nixpkgs.nixlore.dev>
References: <210309@nixpkgs.nixlore.dev> <210309.patch.2c790c27f6a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210309#discussion_r1101856345
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/volantes-cursors/default.nix b/pkgs/data/icons/volantes-cursors/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeBuildInputs = [ inkscape xcursorgen ];
> +
> +  buildPhase = ''
> +    make build
> +  '';
> +
> +  installPhase = ''
> +    DESTDIR=$out PREFIX= make install

This can be achieved with `makeFlags`, which is nicer than overriding the installPhase.
