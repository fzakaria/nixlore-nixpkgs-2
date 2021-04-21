From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 21 Apr 2021 06:05:41 +0000
Message-ID: <117881.c823801882@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-823801882
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real problem seems to be:
```
/nix/store/ra8yvijdfjcs5f66b99gdjn86gparrbz-bash-4.4-p23/bin/bash: -c: line 0: syntax error near unexpected token `('
/nix/store/ra8yvijdfjcs5f66b99gdjn86gparrbz-bash-4.4-p23/bin/bash: -c: line 0: `if [ -e "failed to open library: dlopen(libgfortran.5.dylib, 1): image not found" ]; then REALPATH=failed to open library: dlopen(libgfortran.5.dylib, 1): image not found; REALPATH_wd="`pwd`" && REALPATH_=`readlink -n ${REALPATH} || true` && if [ -n "${REALPATH_}" ]; then REALPATH_wd=`dirname "${REALPATH}"`; REALPATH="${REALPATH_}"; fi && if [ -z "`echo ${REALPATH} | grep '^/'`" ]; then REALPATH=${REALPATH_wd}/${REALPATH}; fi && REALPATH_=`otool -D ${REALPATH} | tail -n +2 | sed -e 's/^@.*$//'` && if [ -n "${REALPATH_}" ]; then REALPATH_wd=`dirname "${REALPATH}"`; REALPATH=${REALPATH_}; if [ -z "`echo ${REALPATH} | grep '^/'`" ]; then REALPATH=${REALPATH_wd}/${REALPATH}; fi; fi && [ -e "$REALPATH" ] && ([ ! -e "/private/tmp/nix-build-julia-1.6.0.drv-0/source/usr/lib/julia/libgfortran.5.dylib" ] || rm "/private/tmp/nix-build-julia-1.6.0.drv-0/source/usr/lib/julia/libgfortran.5.dylib") && echo ln -sf "$REALPATH" "/private/tmp/nix-build-julia-1.6.0.drv-0/source/usr/lib/julia/libgfortran.5.dylib" && ln -sf "$REALPATH" "/private/tmp/nix-build-julia-1.6.0.drv-0/source/usr/lib/julia/libgfortran.5.dylib"; else if [ "" != "ALLOW_FAILURE" ]; then echo "System library symlink failure: Unable to locate libgfortran.5.dylib on your system!" >&2; false; fi; fi'
```

Looks like figuring out some path errored out due to libfortran not being loaded correctly?

> At least as of nixos-20.09, all of the julia packages are marked broken

Well, on unstable the tests are disabled, and things partially work, and the change is relative to unstable.

I could just manually pick the addition of 1.6 and merge it now if it won't make fixing the remaining things too anoying due to rebase.
