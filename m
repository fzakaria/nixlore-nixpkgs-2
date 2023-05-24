From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix build
Date: Wed, 24 May 2023 09:34:06 +0000
Message-ID: <233511.rc1203793800@nixpkgs.nixlore.dev>
In-Reply-To: <233511.patch.9de86832f4e2@nixpkgs.nixlore.dev>
References: <233511@nixpkgs.nixlore.dev> <233511.patch.9de86832f4e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233511#discussion_r1203793800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
> @@ -27,7 +27,10 @@ npmInstallHook() {
>      local -r nodeModulesPath="$packageOut/node_modules"
>  
>      if [ ! -d "$nodeModulesPath" ]; then
> -        npm prune --omit dev --no-save $npmInstallFlags "${npmInstallFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
> +        if [ -z "${dontNpmPrune-}" ]; then

Shouldn't we add this to the doc?
