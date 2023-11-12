From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sun, 12 Nov 2023 20:25:51 +0000
Message-ID: <234470.rc1390476331@nixpkgs.nixlore.dev>
In-Reply-To: <234470.rc1208078545@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev> <234470.rc1208078545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#discussion_r1390476331
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
> @@ -0,0 +1,70 @@
> [...]
> +    make -C src/common install
> +    make -C src/include install
> +    make -C src/interfaces/libpq install
> +    make -C src/port install
> +
> +    mkdir -p $dev/{bin,lib}
> +    mv $out/bin/pg_config $dev/bin/pg_config
> +    mv $out/lib/*.a $dev/lib/

> Do we really need the static library to exist at all?

I don't think it has to be a blocker. Though one of the reasons people were asking for a separate `libpq` package was that `postgresql.lib` was difficult to build statically. We can add it later.
