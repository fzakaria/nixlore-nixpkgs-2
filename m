From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sun, 04 Sep 2022 06:16:35 +0000
Message-ID: <189539.rc962256917@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962184558@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962184558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962256917
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -0,0 +1,80 @@
> [...]
> +    export npm_config_nodedir="@nodeSrc@"
> +
> +    npm config set cache "$npmDeps"
> +    npm config set offline true
> +    npm config set progress false
> +
> +    cacheLockfile="$npmDeps/package-lock.json"
> +    srcLockfile="$NIX_BUILD_TOP/$sourceRoot/package-lock.json"

Relying on `$NIX_BUILD_TOP` breaks using `nix-shell` and `keepBuildTree` (https://github.com/NixOS/nixpkgs/issues/138554), so please don't :-)
