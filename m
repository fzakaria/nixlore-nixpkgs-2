From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 18:33:19 +0000
Message-ID: <189539.rc962189551@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962186767@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962186767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962189551
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
> @@ -0,0 +1,17 @@
> [...]
> +    echo "$PWD"
> +
> +    npm run "$npmBuildScript"
> +
> +    runHook postBuild
> +}
> +
> +if [ -n "${npmBuildScript-}" ] && [ -z "${buildPhase-}" ]; then

Sometimes you want to add your own build phase when using these hooks individually -- this protects against not setting that while using the default build phase, at least I think that's the reason (stole from Cargo).
