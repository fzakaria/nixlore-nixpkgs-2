From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 20:12:17 +0000
Message-ID: <189539.rc963112881@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963112881
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh
> @@ -0,0 +1,30 @@
> [...]
> +
> +    local packageOut="$out/lib/node_modules/$pname"
> +
> +    while IFS= read -r file; do
> +        local dest="$packageOut/$(dirname "$file")"
> +        mkdir -p "$dest"
> +        cp "$file" "$dest"
> +    done < <(@jq@ --raw-output '.[0] | .files | map(.path) | join("\n")' <<< "$(npm pack --json --dry-run)")

```suggestion
    done < <(@jq@ --raw-output '.[0].files | map(.path) | join("\n")' <<< "$(npm pack --json --dry-run)")
```
