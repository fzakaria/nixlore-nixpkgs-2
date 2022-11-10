From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 10 Nov 2022 16:07:00 +0000
Message-ID: <189539.rc1019336813@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r1019336813
X-GitHub-Login: lilyinstarlight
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

@winterqt, should this `npm` command also be passed `npmFlags`?

```suggestion
        npm prune --omit dev $npmFlags "${npmFlagsArray[@]}"
```

While testing `buildNpmPackage`, I ran into `ENOTCACHED` issues during install with a package that required `--legacy-peer-deps`. The problem seemed to be that flag wasn't getting passed to `npm prune`, and making the change above fixes it

Thank you again for your work on this!
