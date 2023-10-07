From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-npm-package: give a hint when npm prune fails
Date: Sat, 07 Oct 2023 19:55:40 +0000
Message-ID: <255984.rc1349567661@nixpkgs.nixlore.dev>
In-Reply-To: <255984.rc1348094554@nixpkgs.nixlore.dev>
References: <255984@nixpkgs.nixlore.dev> <255984.rc1348094554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255984#discussion_r1349567661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
> @@ -34,7 +34,16 @@ npmInstallHook() {
> [...]
> -            npm prune --omit=dev --no-save ${npmWorkspace+--workspace=$npmWorkspace} $npmPruneFlags "${npmPruneFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"
> +            if ! npm prune --omit=dev --no-save ${npmWorkspace+--workspace=$npmWorkspace} $npmPruneFlags "${npmPruneFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"; then
> +              echo
> +              echo
> +              echo 'ERROR: `npm prune --omit=dev` failed'
> +              echo
> +              echo 'If npm tried to download additional dependencies above, try setting `dontNpmPrune = true`'
> +              echo

Makes total sense, I should have come up with that myself. Thanks. Ammended.
