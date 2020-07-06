From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: add fotran build argument
Date: Mon, 06 Jul 2020 13:00:27 +0000
Message-ID: <89299.rc450203444@nixpkgs.nixlore.dev>
In-Reply-To: <89299.rc449932897@nixpkgs.nixlore.dev>
References: <89299@nixpkgs.nixlore.dev> <89299.rc449932897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89299#discussion_r450203444
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -2,27 +2,31 @@
> [...]
>  
> -  nativeBuildInputs = [ blas gfortran.cc.lib lapack python ];
> +  nativeBuildInputs = [ blas gfortran gfortran.cc.lib lapack python ];
>  
> -  prePatch = stdenv.lib.optionalString stdenv.isDarwin ''
> +  prePatch = ''
> +    substituteInPlace configure \
> +      --replace /bin/sh /usr/bin/python

Hihi, yes, I do. If upstream does weird things, we have to keep pace, I guess. Here is the current version of the configure script:
```
#!/bin/sh

"true" '''\'
for pyimpl in python3 python python2; do
  which $pyimpl > /dev/null 2>&1  && echo "Using $pyimpl for Python" && exec $pyimpl "$0" "$@"
done
echo "Error! Could not locate python! Please install and have python3, python, or python2 in PATH."
echo "Or use: /path/to/valid/python configure $@"
exit 127
'''

import sys, os

if sys.version_info < (2,6) or (sys.version_info >= (3,0) and sys.version_info < (3,4)):
  print('************************************************************************')
  print('*      Python version 2.6+ or 3.4+ is required to run ./configure      *')
  print('*         Try: "python2.7 ./configure" or "python3 ./configure"        *')
  print('************************************************************************')
  sys.exit(4)

sys.path.insert(0, os.path.abspath('config'))
import configure
configure.petsc_configure([])
````

TL;DR Upstream does some ugly she-py-bang stuff to find a suitable python executor, my change streamlines this process.
