From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: init at 16.1
Date: Sat, 23 Dec 2023 16:32:12 +0000
Message-ID: <234470.rc1435646939@nixpkgs.nixlore.dev>
In-Reply-To: <234470.patch.0410194b4d5d@nixpkgs.nixlore.dev>
References: <234470@nixpkgs.nixlore.dev> <234470.patch.0410194b4d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234470#discussion_r1435646939
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
> @@ -0,0 +1,61 @@
> [...]
> +  separateDebugInfo = true;
> +
> +  buildFlags = [ "submake-libpq" "submake-libpgport" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    make -C src/bin/pg_config install

This is wrong:
```
$ pg_config

...
LIBDIR = /nix/store/mvwrr8g7m7xk39k47qbnwsdg28cby2x2-libpq-16.1-dev/lib
...
```

This probably needs to be patched the same way as the complete postgres package. Hence it's necessary to reach an agreement with the maintainers first.
