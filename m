From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sun, 12 Nov 2023 02:26:49 +0000
Message-ID: <234470.rc1390318876@nixpkgs.nixlore.dev>
In-Reply-To: <234470.patch.0410194b4d5d@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev> <234470.patch.0410194b4d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#discussion_r1390318876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
> @@ -0,0 +1,70 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    make -C src/bin/pg_config
> +    make -C src/common
> +    make -C src/include
> +    make -C src/interfaces/libpq
> +    make -C src/port

This is ignoring buildFlags and other standard flags like -j$NIX_BUILD_CORES
