From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: fix updateScript
Date: Thu, 28 Sep 2023 17:47:20 +0000
Message-ID: <257810.rc1340489168@nixpkgs.nixlore.dev>
In-Reply-To: <257810.patch.ded07331ce26@nixpkgs.nixlore.dev>
References: <257810@nixpkgs.nixlore.dev> <257810.patch.ded07331ce26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257810#discussion_r1340489168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
> @@ -77,7 +77,7 @@ trap cleanup EXIT
>  
>  echo "Fetching source code $REVISION"
>  JSON=$(nix-prefetch-github "$OWNER" "$REPO" --rev "$REVISION" 2> $WORK_DIR/nix-prefetch-git.out)
> -HASH="$(echo "$JSON" | jq -r .sha256)"
> +HASH="$(echo "$JSON" | jq -r .hash)"
>  HASH="$(nix hash to-sri --type sha256 "$HASH")"

If we already have hash we don't need to convert it to sri
