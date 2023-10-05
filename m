From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-npm-package: give a hint when npm prune fails
Date: Thu, 05 Oct 2023 23:22:36 +0000
Message-ID: <255984.rc1348094554@nixpkgs.nixlore.dev>
In-Reply-To: <255984.patch.30992a8c51b2@nixpkgs.nixlore.dev>
References: <255984@nixpkgs.nixlore.dev> <255984.patch.30992a8c51b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255984#discussion_r1348094554
X-GitHub-Login: lilyinstarlight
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

```suggestion
              echo
              echo
              echo "ERROR: npm prune step failed"
              echo
              echo 'If npm tried to download additional dependencies above, try setting `dontNpmPrune = true`.'
              echo
```

Maybe don't quote a command that may be wrong if someone sets, e.g. `npmPruneFlags = ["--something"]`, and gets confused why the error message doesn't match what their command is supposed to be

Also could you update the commit message to `buildNpmPackage: ...` so that it's not missed when something searches the commit log for `buildNpmPackage`?

Otherwise this looks lovely, thank you!
