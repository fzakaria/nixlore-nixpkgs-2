From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miopen: init at 2.18.0-5.3.3
Date: Sun, 27 Nov 2022 13:13:47 +0000
Message-ID: <202476.rc1032929769@nixpkgs.nixlore.dev>
In-Reply-To: <202476.patch.5a5e63cb6507@nixpkgs.nixlore.dev>
References: <202476@nixpkgs.nixlore.dev> <202476.patch.5a5e63cb6507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202476#discussion_r1032929769
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miopen/default.nix b/pkgs/development/libraries/miopen/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +    cp -a ${kdbs.gfx90a68} src/kernels/gfx90a68.kdb
> +    cp -a ${kdbs.gfx90a6e} src/kernels/gfx90a6e.kdb
> +  '';
> +
> +  # Unfortunately, it seems like we have to call make on these manually
> +  postBuild = lib.optionalString buildDocs ''
> +    export HOME=$(mktemp -d)
> +    make doc

sphinxHook :)
