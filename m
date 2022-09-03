From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 18:29:27 +0000
Message-ID: <189539.rc962189201@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962184814@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962184814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962189201
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -0,0 +1,80 @@
> [...]
> +    npm config set progress false
> +
> +    cacheLockfile="$npmDeps/package-lock.json"
> +    srcLockfile="$NIX_BUILD_TOP/$sourceRoot/package-lock.json"
> +
> +    echo "Validating consistency between $srcLockfile and $cacheLockfile"
> +
> +    if ! @diff@ $srcLockfile $cacheLockfile; then

See [here](https://github.com/NixOS/nixpkgs/blob/f973fd788a43132d868de4ffaa7a8dc1496e0d38/pkgs/build-support/node/build-npm-package/hooks/default.nix#L31-33) for a rationale (also taken from the Cargo hook).
