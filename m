From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Sun, 17 Oct 2021 15:37:13 +0000
Message-ID: <140701.rc730434410@nixpkgs.nixlore.dev>
In-Reply-To: <140701.patch.b4e2ea5d90d0@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev> <140701.patch.b4e2ea5d90d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#discussion_r730434410
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/keytar/update.sh b/pkgs/applications/networking/instant-messengers/element/keytar/update.sh
> @@ -1,19 +1,38 @@
> [...]
>  yarn import
> -yarn2nix > yarn.nix
>  rm -rf node_modules package.json package-lock.json
> +yarn_hash=$(prefetch-yarn-deps yarn.lock)
> +
> +src_hash=$(nix-prefetch-github atom node-keytar --rev v${version} | jq -r .sha256)
> +
> +cat > data.json << EOF

```suggestion
cat > pin.json << EOF
```
I think `pin.json` is slightly better than `versions.json` because hashes aren't versions, but if you have an even better idea, that's great.
