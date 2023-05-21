From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Sun, 21 May 2023 14:34:29 +0000
Message-ID: <206477.rc1199777947@nixpkgs.nixlore.dev>
In-Reply-To: <206477.rc1125735708@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev> <206477.rc1125735708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#discussion_r1199777947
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

Good enough for me
