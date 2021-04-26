From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] common-updater-scripts: Support flake-compat repos
Date: Mon, 26 Apr 2021 00:22:46 +0000
Message-ID: <120488.rc619905767@nixpkgs.nixlore.dev>
In-Reply-To: <120488.rc619649044@nixpkgs.nixlore.dev>
References: <120488@nixpkgs.nixlore.dev> <120488.rc619649044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120488#discussion_r619905767
X-GitHub-Login: SuperSandro2000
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

Well thats the case for echo but anything other before a pipe can fail and the script wouldn't abort. ``set -eou pipefail`` should be set at the top of every sh file.
