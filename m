From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-jet: init at 2.9.0
Date: Fri, 03 Feb 2023 06:13:00 +0000
Message-ID: <211425.rc1095390723@nixpkgs.nixlore.dev>
In-Reply-To: <211425.patch.9d27ddc95c12@nixpkgs.nixlore.dev>
References: <211425@nixpkgs.nixlore.dev> <211425.patch.9d27ddc95c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211425#discussion_r1095390723
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-jet/default.nix b/pkgs/development/tools/go-jet/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "typesafety"
> +  ];
> +
> +  preBuild = ''
> +    # removing the tests which depend on external data
> +    rm -rf tests/sqlite
> +    rm -rf tests/postgres
> +    rm -rf tests/mysql

```suggestion
    rm -r tests/{sqlite,postgres,mysql}
```
