From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sat, 09 Dec 2023 14:18:27 +0000
Message-ID: <234470.rc1421427301@nixpkgs.nixlore.dev>
In-Reply-To: <234470.rc1390318876@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev> <234470.rc1390318876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#discussion_r1421427301
X-GitHub-Login: Ma27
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

I don't think so. Please note that `SHELL=$SHELL` is also relevant. Not sure if we want to include `makeFlags`/etc in each invocation here as well.

Regarding what's exactly passed to `make` in `buildPhase` by default, please look at the `buildPhase`-function in `pkgs/stdenv/generic/setup.sh`.
