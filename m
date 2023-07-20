From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pipInstallFlags to all pip install invocations in python hooks
Date: Thu, 20 Jul 2023 11:57:57 +0000
Message-ID: <244444.rc1269358828@nixpkgs.nixlore.dev>
In-Reply-To: <244444.patch.8f6c8b932b70@nixpkgs.nixlore.dev>
References: <244444@nixpkgs.nixlore.dev> <244444.patch.8f6c8b932b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244444#discussion_r1269358828
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
> @@ -33,7 +35,7 @@ setuptoolsShellHook() {
>          export PYTHONPATH="$tmp_path/@pythonSitePackages@:$PYTHONPATH"
>          mkdir -p "$tmp_path/@pythonSitePackages@"
>          eval "@pythonInterpreter@ -m pip install -e . --prefix $tmp_path \
> -          --no-build-isolation >&2"
> +          --no-build-isolation $pipInstallFlags >&2"

You do have a point about this flag though! And this is a change in behavior that needs to be documented. I also wonder: very few packages depend on `setuptoolsBuildHook`, so how did this requirement arise for you?
