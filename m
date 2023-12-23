From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sat, 23 Dec 2023 16:23:02 +0000
Message-ID: <234470.rc1435644427@nixpkgs.nixlore.dev>
In-Reply-To: <234470.rc1435617893@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev> <234470.rc1435617893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#discussion_r1435644427
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
> @@ -0,0 +1,70 @@
> [...]
> +  nativeBuildInputs = [ pkg-config tzdata ];
> +  buildInputs = [ openssl zlib icu ]
> +    ++ lib.optional gssSupport libkrb5;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    make -C src/bin/pg_config

Turns out there's a `submake-libpq` makefile build target. But there's no equivalent for installing these unfortunately.
