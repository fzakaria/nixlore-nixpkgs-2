From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Sat, 15 Jul 2023 23:54:38 +0000
Message-ID: <243459.rc1264585433@nixpkgs.nixlore.dev>
In-Reply-To: <243459.patch.fd18043cc185@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.patch.fd18043cc185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264585433
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/irrd/default.nix b/pkgs/servers/misc/irrd/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +    while ! redis-cli --scan ; do
> +      echo waiting for redis
> +      sleep 1
> +    done
> +
> +    export IRRD_DATABASE_URL="postgres:///$PGDATABASE"
> +    export IRRD_REDIS_URL="redis://localhost/1"
> +  '';

```suggestion
  preCheck = ''
    redis-server &
    REDIS_PID=$!

    while ! redis-cli --scan ; do
      echo waiting for redis
      sleep 1
    done

    export IRRD_DATABASE_URL="postgres:///$PGDATABASE"
    export IRRD_REDIS_URL="redis://localhost/1"
  '';
  
  postCheck = ''
    kill $REDIS_PID
  '';
```

Stopping redis-server here prevents it from hanging on darwin.
