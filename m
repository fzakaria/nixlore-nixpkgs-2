From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 0.112.1 -> 1.0.0
Date: Fri, 14 Oct 2022 20:29:47 +0000
Message-ID: <195838.rc996116300@nixpkgs.nixlore.dev>
In-Reply-To: <195838.patch.f6ca99b86d2e@nixpkgs.nixlore.dev>
References: <195838@nixpkgs.nixlore.dev> <195838.patch.f6ca99b86d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195838#discussion_r996116300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/update.sh b/pkgs/tools/security/semgrep/update.sh
> @@ -0,0 +1,149 @@
> [...]
> +
> +# loop through platforms for core
> +nix-instantiate -E "with import $NIXPKGS_ROOT {}; builtins.attrNames semgrep.common.core.data" --eval --strict --json \
> +| jq '.[]' -r \
> +| while read -r PLATFORM; do
> +    echo "Updating core for $PLATFORM"
> +    SUFFIX=$(coreSuffix "$PLATFORM")
> +    OLD_HASH=$(coreHash "$PLATFORM")

```suggestion
    SUFFIX=$(instantiateClean semgrep.common.core.data."$PLATFORM".suffix)
    OLD_HASH=$(instantiateClean semgrep.common.core.data."$PLATFORM".sha256)
```
