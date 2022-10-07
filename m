From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Fri, 07 Oct 2022 19:19:20 +0000
Message-ID: <189539.rc990436459@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r990436459
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh
> @@ -0,0 +1,37 @@
> [...]
> +        echo
> +
> +        exit 1
> +    fi
> +
> +    runHook preBuild
> +
> +    if ! eval "npm run $npmBuildScript $npmBuildFlagsArray $npmFlagsArray"; then

See https://github.com/NixOS/nixpkgs/pull/189539#discussion_r990434397, here you'll need to `eval "npmFlags=($npmFlags)"` beforehand to make the list propagation work correctly. Same for the other flags, and same for the other build hooks.
