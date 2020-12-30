From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [reverted] python2 and python3: reproducible builds
Date: Wed, 30 Dec 2020 15:03:08 +0000
Message-ID: <107965.rc550224545@nixpkgs.nixlore.dev>
In-Reply-To: <107965.patch.8883f85d4bc3@nixpkgs.nixlore.dev>
References: <107965@nixpkgs.nixlore.dev> <107965.patch.8883f85d4bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107965#discussion_r550224545
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -260,14 +277,18 @@ in with passthru; stdenv.mkDerivation ({
> [...]
> +        # Python 3.7 implements PEP 552, introducing support for deterministic bytecode.
> +        # compileall by used this checked-hash method by default when `SOURCE_DATE_EPOCH` is set.
>          # We exclude lib2to3 because that's Python 2 code which fails
> -        # We rebuild three times, once for each optimization level
> -        find $out -name "*.py" | $out/bin/python -m compileall -q -f -x "lib2to3" -i -
> -        find $out -name "*.py" | $out/bin/python -O -m compileall -q -f -x "lib2to3" -i -
> -        find $out -name "*.py" | $out/bin/python -OO -m compileall -q -f -x "lib2to3" -i -
> +        find $out -name "*.py" | ${pythonForBuildInterpreter} -O  -m compileall -q -f -x "lib2to3" -i -

python 2 stores optimized bytecode in .pyo and stores only one level, not two. Thus we need to choose.
