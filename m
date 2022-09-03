From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 18:25:52 +0000
Message-ID: <189539.rc962188933@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962184558@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962184558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962188933
X-GitHub-Login: winterqt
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

> I think we can depend on always being in `sourceRoot` when this phase executes. Just `./package-lock.json` should do the trick.

I went off how the Cargo setup hook does this.
