From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pip: allow setting reproducible temporary directory via NIX_PIP_INSTALL_TMPDIR
Date: Mon, 22 Jun 2020 14:28:43 +0000
Message-ID: <91272.rc443599875@nixpkgs.nixlore.dev>
In-Reply-To: <91272.rc443599066@nixpkgs.nixlore.dev>
References: <91272@nixpkgs.nixlore.dev> <91272.rc443599066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91272#discussion_r443599875
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pip-install-hook.sh b/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
> @@ -11,7 +11,9 @@ pipInstallPhase() {
>      export PYTHONPATH="$out/@pythonSitePackages@:$PYTHONPATH"
>  
>      pushd dist || return 1
> -    @pythonInterpreter@ -m pip install ./*.whl --no-index --prefix="$out" --no-cache $pipInstallFlags --build tmpbuild
> +    mkdir tmpbuild
> +    NIX_PIP_INSTALL_TMPDIR=tmpbuild @pythonInterpreter@ -m pip install ./*.whl --no-index --prefix="$out" --no-cache $pipInstallFlags
> +    rm -rf tmpbuild

Oh right, because now its not a temp dir that is automatically clean up by pip...
