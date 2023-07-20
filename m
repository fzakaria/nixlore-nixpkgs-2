From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pipInstallFlags to all pip install invocations in python hooks
Date: Thu, 20 Jul 2023 11:57:17 +0000
Message-ID: <244444.rc1269358187@nixpkgs.nixlore.dev>
In-Reply-To: <244444.patch.8f6c8b932b70@nixpkgs.nixlore.dev>
References: <244444@nixpkgs.nixlore.dev> <244444.patch.8f6c8b932b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244444#discussion_r1269358187
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
> @@ -25,7 +27,7 @@ pipShellHook() {
>        export PYTHONPATH="$tmp_path/@pythonSitePackages@:$PYTHONPATH"
>        mkdir -p "$tmp_path/@pythonSitePackages@"
>        @pythonInterpreter@ -m pip install -e . --prefix "$tmp_path" \
> -         --no-build-isolation >&2
> +         --no-build-isolation $pipInstallFlags >&2

In https://github.com/NixOS/nixpkgs/pull/239969 (cherry picked into https://github.com/NixOS/nixpkgs/pull/244135 ), I added support for `pipBuildFlags`, so this part is not needed once #244135 is merged.
