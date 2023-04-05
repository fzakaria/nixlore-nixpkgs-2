From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Wed, 05 Apr 2023 01:34:56 +0000
Message-ID: <206477.rc1157922781@nixpkgs.nixlore.dev>
In-Reply-To: <206477.rc1125735708@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev> <206477.rc1125735708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#discussion_r1157922781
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

I'll add one when I get more time to work on these PRs tomorrow or Thursday
