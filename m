From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.citus: init at 10.0.3
Date: Mon, 05 Jul 2021 17:11:19 +0000
Message-ID: <129284.rc664057827@nixpkgs.nixlore.dev>
In-Reply-To: <129284.patch.54886e121a01@nixpkgs.nixlore.dev>
References: <129284@nixpkgs.nixlore.dev> <129284.patch.54886e121a01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129284#discussion_r664057827
X-GitHub-Login: SuperSandro2000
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

This looks really hacky. Also this probably breaks when building two times the package in parallel. It must at least use $TMP or mktemp -d.
