From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kent: add headers to the package
Date: Sat, 06 May 2023 15:54:00 +0000
Message-ID: <223411.rc1186714424@nixpkgs.nixlore.dev>
In-Reply-To: <223411.patch.e027a5d8368a@nixpkgs.nixlore.dev>
References: <223411@nixpkgs.nixlore.dev> <223411.patch.e027a5d8368a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223411#discussion_r1186714424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -43,22 +43,23 @@ stdenv.mkDerivation rec {
>      export CFLAGS="-fPIC"
>      export MYSQLINC=$(mysql_config --include | sed -e 's/^-I//g')
>      export MYSQLLIBS=$(mysql_config --libs)
> -    export DESTBINDIR=$NIX_BUILD_TOP/bin
> -    export HOME=$NIX_BUILD_TOP
> +    export HOME=$(pwd)

```suggestion
    export HOME=$TMPDIR
```
otherwise we might litter the current directory with random files which might end up in $out
