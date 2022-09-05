From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 19:16:04 +0000
Message-ID: <189539.rc963098158@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963098158
X-GitHub-Login: IvarWithoutBones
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

This would break if  `name` is set instead of `pname`. In `build-npm-package/default.nix` you circumvented that with this:
 ```nix
{ name ? "${args.pname}-${args.version}"
```
We should probably inherit `name` from that and switch this over to  `$out/lib/node_modules/$name`.
