From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mariadb: init at 1.0.9
Date: Thu, 23 Dec 2021 07:46:48 +0000
Message-ID: <150004.rc774380073@nixpkgs.nixlore.dev>
In-Reply-To: <150004.patch.e15100a2265b@nixpkgs.nixlore.dev>
References: <150004@nixpkgs.nixlore.dev> <150004.patch.e15100a2265b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150004#discussion_r774380073
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    extension = "zip";
> +  };
> +
> +  nativeBuildInputs = [
> +    libmysqlclient
> +  ];
> +
> +  pythonImportsCheck = [ "mariadb" ];

```suggestion
  # Requires a running MariaDB instance
  doCheck = false;

  pythonImportsCheck = [ "mariadb" ];
```

No tests are run. Thus, we can skip `checkPhase`.

```bash
running build_ext
copying build/lib.linux-x86_64-3.9/mariadb/_mariadb.cpython-39-x86_64-linux-gnu.so -> mariadb

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
```
