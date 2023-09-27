From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: generate and read yarn hash from dependencies dir
Date: Wed, 27 Sep 2023 22:51:51 +0000
Message-ID: <255009.rc1339306761@nixpkgs.nixlore.dev>
In-Reply-To: <255009.patch.3ffce56f46a4@nixpkgs.nixlore.dev>
References: <255009@nixpkgs.nixlore.dev> <255009.patch.3ffce56f46a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255009#discussion_r1339306761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
> @@ -77,7 +77,8 @@ trap cleanup EXIT
>  
>  echo "Fetching source code $REVISION"
>  JSON=$(nix-prefetch-github "$OWNER" "$REPO" --rev "$REVISION" 2> $WORK_DIR/nix-prefetch-git.out)
> -HASH=$(echo "$JSON" | jq -r .hash)
> +HASH="$(echo "$JSON" | jq -r .sha256)"
> +HASH="$(nix hash to-sri --type sha256 "$HASH")"

This breaks the update script if you are on nixos-unstable. Going to revert it.
