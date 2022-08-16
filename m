From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pip-build-hook.sh: support enableParallelBuilding
Date: Tue, 16 Aug 2022 07:37:31 +0000
Message-ID: <186874.rc946433979@nixpkgs.nixlore.dev>
In-Reply-To: <186874.patch.957d8b167bd8@nixpkgs.nixlore.dev>
References: <186874@nixpkgs.nixlore.dev> <186874.patch.957d8b167bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186874#discussion_r946433979
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
> @@ -23,8 +23,12 @@ pipShellHook() {
> [...]
>        export PATH="$tmp_path/bin:$PATH"
>        export PYTHONPATH="$tmp_path/@pythonSitePackages@:$PYTHONPATH"
> +      if [ -z "$enableParallelBuilding" ]; then
> +        export MAKEFLAGS+=" -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES"
> +      fi
>        mkdir -p "$tmp_path/@pythonSitePackages@"
>        @pythonInterpreter@ -m pip install -e . --prefix "$tmp_path" \
> +         ${enableParallelBuilding:+--install-option="--parallel=$NIX_BUILD_CORES"} \

this option is also build-system dependent, in this case, setuptools. It is for `setup.py install` which is not used by this hook, as this hook installs a wheel that was built in the build phase.
