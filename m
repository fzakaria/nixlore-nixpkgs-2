From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: pip: 20.2.4 -> 20.3
Date: Tue, 01 Dec 2020 05:35:18 +0000
Message-ID: <105540.rc533083552@nixpkgs.nixlore.dev>
In-Reply-To: <105540.patch.22650c2551ba@nixpkgs.nixlore.dev>
References: <105540@nixpkgs.nixlore.dev> <105540.patch.22650c2551ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105540#discussion_r533083552
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pip-install-hook.sh b/pkgs/development/interpreters/python/hooks/pip-install-hook.sh
> @@ -11,7 +11,7 @@ pipInstallPhase() {
>      export PYTHONPATH="$out/@pythonSitePackages@:$PYTHONPATH"
>  
>      pushd dist || return 1
> -    @pythonInterpreter@ -m pip install ./*.whl --no-index --no-warn-script-location --prefix="$out" --no-cache $pipInstallFlags --build tmpbuild

The --build argument has been deprecated in pip 20.3. See: pypa/pip#9049
