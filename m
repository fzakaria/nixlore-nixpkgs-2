From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 19:27:36 +0000
Message-ID: <189539.rc963101164@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc963098158@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc963098158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963101164
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
> @@ -0,0 +1,30 @@
> [...]
> +    echo "Executing npmInstallHook"
> +
> +    runHook preInstall
> +
> +    # `npm pack` writes to cache
> +    npm config delete cache
> +
> +    local packageOut="$out/lib/node_modules/$pname"

I meant to use the name from `package.json` here (which is more correct), not sure why I used `$pname`, oops.
