From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] common-updater-scripts: Support flake-compat repos
Date: Sat, 24 Apr 2021 14:20:21 +0000
Message-ID: <120488.rc619665341@nixpkgs.nixlore.dev>
In-Reply-To: <120488.rc619649044@nixpkgs.nixlore.dev>
References: <120488@nixpkgs.nixlore.dev> <120488.rc619649044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120488#discussion_r619665341
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
> @@ -75,11 +79,39 @@ if [[ -z "$versionKey" ]]; then
> [...]
>      fi
> +
> +    # flake-compat will return paths in the Nix store, we need to correct for that.
> +    possiblyOutPath=$(nix-instantiate $systemArg --eval -E "with $importTree; outPath" | tr -d '"')
> +    if [[ -n "$possiblyOutPath" ]]; then
> +        outPathEscaped=$(echo "$possiblyOutPath" | sed 's#[$^*\\.[|]#\\&#g')
> +        pwdEscaped=$(echo "$PWD" | sed 's#[$^*\\.[|]#\\&#g')
> +        nixFile=$(echo "$nixFile" | sed "s|^$outPathEscaped|$pwdEscaped|")

I do not think `echo` can fail in normal circumstances. Moreover, `pipefail` might be more trouble than it is worth: https://www.reddit.com/r/bash/comments/mivbcm/the_set_o_pipefail_is_not_a_best_practice/
