From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 18:30:13 +0000
Message-ID: <189539.rc963085224@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962186767@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962186767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963085224
X-GitHub-Login: IvarWithoutBones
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

Hmm, it sounds to me like that could cause a fair bit of confusion when including this hook manually. Sounds to me like we want to error out instead in that case, silently ignoring the build phase is not very intuative. 

Otherwise we end up not building anything which will cause the future phases to fail.
