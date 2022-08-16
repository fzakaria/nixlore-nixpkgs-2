From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pip-build-hook.sh: support enableParallelBuilding
Date: Tue, 16 Aug 2022 15:42:10 +0000
Message-ID: <186874.rc946948106@nixpkgs.nixlore.dev>
In-Reply-To: <186874.rc946431731@nixpkgs.nixlore.dev>
References: <186874@nixpkgs.nixlore.dev> <186874.rc946431731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186874#discussion_r946948106
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pip-build-hook.sh b/pkgs/development/interpreters/python/hooks/pip-build-hook.sh
> @@ -23,8 +23,12 @@ pipShellHook() {
>        tmp_path=$(mktemp -d)
>        export PATH="$tmp_path/bin:$PATH"
>        export PYTHONPATH="$tmp_path/@pythonSitePackages@:$PYTHONPATH"
> +      if [ -z "$enableParallelBuilding" ]; then
> +        export MAKEFLAGS+=" -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES"

Swapped it to the right phase and set it only during the pip call instead of exporting
