From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Mon, 05 Sep 2022 18:45:57 +0000
Message-ID: <189539.rc963089642@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r963089642
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -0,0 +1,76 @@
> [...]
> +        }
> +    done < <(@jq@ --raw-output 'if .packages != null then
> +        .packages | keys | map(select(. != "")) | join("\n")
> +        else .dependencies | keys | map("node_modules/" + .) | join("\n") end' package-lock.json)
> +
> +    runHook postConfigure
> +
> +    echo "Finished npmSetupHook"

```suggestion
    echo "Finished npmSetupHook"

    runHook postConfigure
```
