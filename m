From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 0.112.1 -> 1.0.0
Date: Fri, 14 Oct 2022 20:32:57 +0000
Message-ID: <195838.rc996123068@nixpkgs.nixlore.dev>
In-Reply-To: <195838.patch.f6ca99b86d2e@nixpkgs.nixlore.dev>
References: <195838@nixpkgs.nixlore.dev> <195838.patch.f6ca99b86d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195838#discussion_r996123068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/update.sh b/pkgs/tools/security/semgrep/update.sh
> @@ -0,0 +1,149 @@
> [...]
> +    echo "Old commit $OLD_REV"
> +    OLD_HASH=$(submoduleHash "$SUBMODULE")
> +    echo "Old hash $OLD_HASH"
> +
> +    NEW_REV=$(get_submodule_commit "$SUBMODULE")
> +    echo "New commit $NEW_REV"
> +
> +    NEW_URL=$(submoduleNewUrl "$SUBMODULE" "$OLD_REV" "$NEW_REV")

```suggestion
    NEW_URL=$(instantiateClean semgrep.passthru.common.submodules."$SUBMODULE".url | sed "s@$OLD_REV@$NEW_REV@g")
```
