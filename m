From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 10 Nov 2022 16:12:07 +0000
Message-ID: <189539.rc1019342675@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc1019336813@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc1019336813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r1019342675
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
> @@ -0,0 +1,43 @@
> [...]
> +        .name + " " + .bin
> +        elif $typ == "object" then .bin | to_entries | map(.key + " " + .value) | join("\n")
> +        else "invalid type " + $typ | halt_error end' package.json)
> +
> +    local -r nodeModulesPath="$packageOut/node_modules"
> +
> +    if [ ! -d "$nodeModulesPath" ]; then
> +        npm prune --omit dev

Oops, sorry about that. Fixed in #200470.
