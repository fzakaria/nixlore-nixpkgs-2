From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Fri, 28 Apr 2023 16:42:16 +0000
Message-ID: <206477.rc1180618217@nixpkgs.nixlore.dev>
In-Reply-To: <206477.rc1125735708@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev> <206477.rc1125735708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#discussion_r1180618217
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -92,20 +96,7 @@ npmConfigHook() {
> [...]
> -    fi
> -
> -    npm rebuild "${npmRebuildFlags[@]}" "${npmFlags[@]}"
> -
> -    if (( lockfileVersion < 2 )); then
> -      rm node_modules/.meow
> -    fi
> +    npm rebuild $npmRebuildFlags "${npmRebuildFlagsArray[@]}" $npmFlags "${npmFlagsArray[@]}"

So this was special handling that wasn't needed anymore, so I'm going to remove the `lockfileVersion` variable entirely. The only place that is sensitive to lockfile version would be `prefetch-npm-deps`, which currently panics when it is not lockfile versions 1-3

Since I don't think a comment would make sense here, should a comment be added elsewhere (e.g. in the docs) or should it be considered sufficient that the fetcher/fixup will panic if it encounters a lockfile that's too new?
