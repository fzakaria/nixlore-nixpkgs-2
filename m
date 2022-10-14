From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 0.112.1 -> 1.0.0
Date: Fri, 14 Oct 2022 20:31:57 +0000
Message-ID: <195838.rc996119853@nixpkgs.nixlore.dev>
In-Reply-To: <195838.patch.f6ca99b86d2e@nixpkgs.nixlore.dev>
References: <195838@nixpkgs.nixlore.dev> <195838.patch.f6ca99b86d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195838#discussion_r996119853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/update.sh b/pkgs/tools/security/semgrep/update.sh
> @@ -0,0 +1,149 @@
> [...]
> +    OLD_HASH=$(submoduleHash "$SUBMODULE")
> +    echo "Old hash $OLD_HASH"
> +
> +    NEW_REV=$(get_submodule_commit "$SUBMODULE")
> +    echo "New commit $NEW_REV"
> +
> +    NEW_URL=$(submoduleNewUrl "$SUBMODULE" "$OLD_REV" "$NEW_REV")
> +    NEW_HASH=$(to_sri "$(nix-prefetch-url "$NEW_URL")")

```suggestion
    NEW_HASH=$(nix --experimental-features nix-command hash to-sri "sha256:$(nix-prefetch-url "$NEW_URL")")
```
