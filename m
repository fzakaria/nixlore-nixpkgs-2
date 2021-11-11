From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] percona: add some tools and new versions
Date: Thu, 11 Nov 2021 14:11:36 +0000
Message-ID: <144578.rc747531483@nixpkgs.nixlore.dev>
In-Reply-To: <144578.patch.2e4cd55db86a@nixpkgs.nixlore.dev>
References: <144578@nixpkgs.nixlore.dev> <144578.patch.2e4cd55db86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144578#discussion_r747531483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/percona/5.7.nix b/pkgs/servers/sql/percona/5.7.nix
> @@ -0,0 +1,84 @@
> [...]
> +    "-DINSTALL_MYSQLSHAREDIR=share/mysql"
> +    "-DINSTALL_DOCDIR=share/mysql/docs"
> +    "-DINSTALL_SHAREDIR=share/mysql"
> +  ];
> +
> +  NIX_LDFLAGS = lib.optionalString stdenv.isLinux "-lgcc_s";
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
