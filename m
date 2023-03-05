From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Sun, 05 Mar 2023 21:16:05 +0000
Message-ID: <206477.rc1125735708@nixpkgs.nixlore.dev>
In-Reply-To: <206477.patch.9f264f69f85e@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev> <206477.patch.9f264f69f85e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#discussion_r1125735708
X-GitHub-Login: RaitoBezarius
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

Could you add a comment to be explicit about the currently known supported lockfile versions for the time being?
