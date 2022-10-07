From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Fri, 07 Oct 2022 07:44:44 +0000
Message-ID: <189539.rc989792836@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r989792836
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -0,0 +1,97 @@
> [...]
> +
> +    echo "Configuring npm"
> +
> +    export HOME=$TMPDIR
> +    export npm_config_nodedir="@nodeSrc@"
> +
> +    local -r lockfileVersion="$(@jq@ .lockfileVersion package-lock.json)"
> +    if [ @nodeVersionMajor@ -gt 14 ] && [ "$lockfileVersion" -eq 1 ]; then


```suggestion
    if (( @nodeVersionMajor@ > 14 )) && (( "$lockfileVersion" == 1 )); then
```
