From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Fri, 02 Jun 2023 06:30:59 +0000
Message-ID: <234470.rc1213976806@nixpkgs.nixlore.dev>
In-Reply-To: <234470.rc1208078545@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev> <234470.rc1208078545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#discussion_r1213976806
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

Anecdotally I've had it accidentally pick up static outputs instead of dynamic ones at some point. But I'm struggling to reproduce it. That would be one case for having a separate `static` output. We could optionally include it in `dev` if `isStatic` is set.
