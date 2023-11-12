From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sun, 12 Nov 2023 20:18:19 +0000
Message-ID: <234470.rc1390475200@nixpkgs.nixlore.dev>
In-Reply-To: <234470.rc1390318876@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev> <234470.rc1390318876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#discussion_r1390475200
X-GitHub-Login: szlend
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

Is there an idiomatic way of doing that when overriding the `buildPhase`? Or should I just include these args when calling `make`?
