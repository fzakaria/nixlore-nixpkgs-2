From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 0.112.1 -> 1.0.0
Date: Sat, 03 Dec 2022 15:05:44 +0000
Message-ID: <195838.rc1038789557@nixpkgs.nixlore.dev>
In-Reply-To: <195838.patch.f6ca99b86d2e@nixpkgs.nixlore.dev>
References: <195838@nixpkgs.nixlore.dev> <195838.patch.f6ca99b86d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195838#discussion_r1038789557
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/update.sh b/pkgs/tools/security/semgrep/update.sh
> @@ -0,0 +1,139 @@
> [...]
> +
> +    if [[ "$OLD_REV" == "$NEW_REV" ]]; then
> +      echo "$SUBMODULE already up to date"
> +      continue
> +    fi
> +
> +    NEW_URL=$(instantiateClean semgrep.passthru.common.submodules."$SUBMODULE".url | sed "s@$OLD_REV@$NEW_REV@g")
> +    NEW_HASH=$(nix --experimental-features nix-command hash to-sri "sha256:$(nix-prefetch-url "$NEW_URL")")

I don't know if this is a good idea to use the experimental nix-command for hashing.
