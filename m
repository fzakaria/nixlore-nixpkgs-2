From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 17:57:26 +0000
Message-ID: <191532.rc973612164@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.6a1359e4a236@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.6a1359e4a236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973612164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/frontend.nix b/pkgs/applications/misc/tandoor-recipes/frontend.nix
> @@ -0,0 +1,56 @@
> [...]
> +    runHook preConfigure
> +
> +    export HOME=$(mktemp -d)
> +    yarn config --offline set yarn-offline-mirror "$yarnOfflineCache"
> +    fixup_yarn_lock yarn.lock
> +    command -v yarn
> +    yarn install --frozen-lockfile --offline --no-progress --non-interactive
> +    patchShebangs node_modules/

```suggestion
    patchShebangs node_modules/.bin/
```
Would that work?
