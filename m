From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpython: add separateDebugInfo, allow use of gdb libpython
Date: Wed, 15 Jul 2020 09:37:15 +0000
Message-ID: <93083.rc454922924@nixpkgs.nixlore.dev>
In-Reply-To: <93083.patch.ede2e00c9fff@nixpkgs.nixlore.dev>
References: <93083@nixpkgs.nixlore.dev> <93083.patch.ede2e00c9fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93083#discussion_r454922924
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -279,6 +279,13 @@ in with passthru; stdenv.mkDerivation {
> [...]
>      find $out -type d -name __pycache__ -print0 | xargs -0 -I {} rm -rf "{}"
> +    '' + ''
> +    # *strip* shebang from libpython gdb script - it should be dual-syntax and
> +    # interpretable by whatever python the gdb in question is using, which may
> +    # not even match the major version of this python. doing this after the
> +    # bytecode compilations for the same reason.
> +    mkdir -p $out/usr/share/gdb
> +    sed '/^#!/d' Tools/gdb/libpython.py > $out/usr/share/gdb/libpython.py

Why not:

```suggestion
    sed '/^#!/d' Tools/gdb/libpython.py > $out/share/gdb/libpython.py
```

?
