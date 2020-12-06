From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor rabbitvcs
Date: Sun, 06 Dec 2020 10:20:08 +0000
Message-ID: <102378.rc537007013@nixpkgs.nixlore.dev>
In-Reply-To: <102378.rc532056110@nixpkgs.nixlore.dev>
References: <102378@nixpkgs.nixlore.dev> <102378.rc532056110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102378#discussion_r537007013
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
> @@ -1,59 +1,85 @@
> [...]
> +      --pycxx-dir=${pycxx.dev}/include \
> +      --svn-inc-dir=${subversion.dev}/include/subversion-1 \
> +      --pycxx-src-dir=${pycxx.dev}/src \
> +      --apr-lib-dir=${apr.out}/lib \
> +      --svn-lib-dir=${subversion.out}/lib \
> +      --svn-bin-dir=${subversion.out}/bin
>    '' + (if !stdenv.isDarwin then "" else ''
>      sed -i -e 's|libpython2.7.dylib|lib/libpython2.7.dylib|' Makefile

This comment is addressed now.
