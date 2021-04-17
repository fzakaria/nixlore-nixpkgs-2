From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fosspay: init at unstable-2020-12-02
Date: Sat, 17 Apr 2021 21:48:27 +0000
Message-ID: <119750.rc615308217@nixpkgs.nixlore.dev>
In-Reply-To: <119750.patch.62703e9f44ef@nixpkgs.nixlore.dev>
References: <119750@nixpkgs.nixlore.dev> <119750.patch.62703e9f44ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119750#discussion_r615308217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fosspay/default.nix b/pkgs/servers/fosspay/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    jinja2
> +    flask_login
> +    psycopg2
> +    bcrypt
> +    sqlalchemy-utils
> +    pystache
> +  ];
> +  py3 = python3.withPackages ppkgs;

```suggestion
  py3 = python3.withPackages(ps: with ps; [
    stripe
    flask
    jinja2
    flask_login
    psycopg2
    bcrypt
    sqlalchemy-utils
    pystache
  ]);
```
