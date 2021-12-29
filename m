From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormar: init at 0.10.23
Date: Wed, 29 Dec 2021 23:24:15 +0000
Message-ID: <152630.rc776523248@nixpkgs.nixlore.dev>
In-Reply-To: <152630.patch.6eb1bf561fda@nixpkgs.nixlore.dev>
References: <152630@nixpkgs.nixlore.dev> <152630.patch.6eb1bf561fda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152630#discussion_r776523248
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ormar/default.nix b/pkgs/development/python-modules/ormar/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    psycopg2
> +    aiomysql
> +    aiosqlite
> +    cryptography
> +
> +    orjson
> +    typing-extensions
> +    importlib-metadata

```suggestion
  ] ++ lib.optionals (pythonOlder "3.8") [
    typing-extensions
    importlib-metadata
```

see [here](https://github.com/collerek/ormar/blob/master/pyproject.toml#L59-L61) and [here](https://github.com/collerek/ormar/blob/master/pyproject.toml#L63-L65).
