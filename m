From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.citus: init at 10.0.3
Date: Mon, 05 Jul 2021 18:50:15 +0000
Message-ID: <129284.rc664089342@nixpkgs.nixlore.dev>
In-Reply-To: <129284.rc664057827@nixpkgs.nixlore.dev>
References: <129284@nixpkgs.nixlore.dev> <129284.rc664057827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129284#discussion_r664089342
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
> @@ -0,0 +1,49 @@
> [...]
> +    zstd.dev
> +  ];
> +
> +  # dirty hack to give us a clean install tree
> +  installPhase = ''
> +    make install DESTDIR=/tmp/citus
> +    mkdir -p $out
> +    mv /tmp/citus/nix/store/*/* $out

Another way is to change the postgres pkgconfig paths, but I don't know any way to override those.
