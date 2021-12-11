From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mariadb: init at 1.0.9
Date: Sat, 11 Dec 2021 09:13:55 +0000
Message-ID: <150004.rc767133052@nixpkgs.nixlore.dev>
In-Reply-To: <150004.patch.e15100a2265b@nixpkgs.nixlore.dev>
References: <150004@nixpkgs.nixlore.dev> <150004.patch.e15100a2265b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150004#discussion_r767133052
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  nativeBuildInputs = [
> +    libmysqlclient
> +  ];
> +
> +  meta = with lib; {
> +    description = "MariaDB Connector/Python";
> +    homepage = "https://github.com/mariadb-corporation/mariadb-connector-python";
> +    license = licenses.lgpl21;

License is is not clear from my point of view. `setup.py` says [`LGPLv2+`](https://github.com/mariadb-corporation/mariadb-connector-python/blob/master/setup.py#L53) and [`LGPL 2.1`](https://github.com/mariadb-corporation/mariadb-connector-python/blob/master/setup.py#L73). LICENSE file content is `GNU LESSER GENERAL PUBLIC LICENSE Version 2.1`.

```suggestion
    license = licenses.lgpl21Only;
```

Best would be if you ask upstream for clarification. Looks like that it could be `lgpl21Only`.
