From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aerospike: drop blanket -Werror
Date: Sun, 03 Oct 2021 00:13:54 +0000
Message-ID: <140306.rc720745629@nixpkgs.nixlore.dev>
In-Reply-To: <140306.patch.b16aacefa299@nixpkgs.nixlore.dev>
References: <140306@nixpkgs.nixlore.dev> <140306.patch.b16aacefa299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140306#discussion_r720745629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/aerospike/default.nix b/pkgs/servers/nosql/aerospike/default.nix
> @@ -15,16 +15,12 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> -
>    preBuild = ''
>      patchShebangs build/gen_version
>      substituteInPlace build/gen_version --replace 'git describe' 'echo ${version}'
> +
> +    # drop blanket -Werror
> +    substituteInPlace make_in/Makefile.in --replace '-Werror' ' '

```suggestion
    substituteInPlace make_in/Makefile.in --replace '-Werror' ''
```
