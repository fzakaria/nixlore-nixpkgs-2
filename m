From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 19:38:25 +0000
Message-ID: <189539.rc963103989@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc963087733@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc963087733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963103989
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -0,0 +1,76 @@
> [...]
> +    export npm_config_nodedir="@nodeSrc@"
> +
> +    npm config set cache "$npmDeps"
> +    npm config set offline true
> +    npm config set progress false
> +
> +    local cacheLockfile="$npmDeps/package-lock.json"
> +    local srcLockfile="$PWD/package-lock.json"


> This should be fine too.

I disagree -- using `$PWD` makes it more clear in the logs what copy we're comparing against.
