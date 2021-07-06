From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.citus: init at 10.0.3
Date: Tue, 06 Jul 2021 13:56:34 +0000
Message-ID: <129284.rc664579615@nixpkgs.nixlore.dev>
In-Reply-To: <129284.rc664057827@nixpkgs.nixlore.dev>
References: <129284@nixpkgs.nixlore.dev> <129284.rc664057827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129284#discussion_r664579615
X-GitHub-Login: marsam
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

I think you can use the expression of the previous attempt https://github.com/NixOS/nixpkgs/pull/38698/commits/4119c9fde040aa0a938974950ad65318bfa4bf16
