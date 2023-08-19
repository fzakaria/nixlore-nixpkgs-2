From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carto: use buildNpmPackage
Date: Sat, 19 Aug 2023 04:13:39 +0000
Message-ID: <249879.rc1299074617@nixpkgs.nixlore.dev>
In-Reply-To: <249879.patch.96e5dce777a5@nixpkgs.nixlore.dev>
References: <249879@nixpkgs.nixlore.dev> <249879.patch.96e5dce777a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249879#discussion_r1299074617
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
> @@ -25,8 +25,7 @@ npmInstallHook() {
>          else "invalid type " + $typ | halt_error end' "${npmWorkspace-.}/package.json")
>  
>      while IFS= read -r man; do
> -        mkdir -p "$out/share/man"
> -        ln -s "$packageOut/$man" "$out/share/man"
> +        installManPage "$packageOut/$man"

This isn't quite accurate either. According to https://docs.npmjs.com/cli/v9/configuring-npm/package-json/#man we're supposed to modify the name of the man page. That would be easiest to do if we modify `installManPage` to accept the man page name as an optional argument.
