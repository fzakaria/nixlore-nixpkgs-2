From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cmake: make check-pc-files hook also check .cmake files
Date: Mon, 07 Aug 2023 11:21:55 +0000
Message-ID: <247474.rc1285734095@nixpkgs.nixlore.dev>
In-Reply-To: <247474.rc1285260798@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev> <247474.rc1285260798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474#discussion_r1285734095
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/check-improper-prefix-hook.sh b/pkgs/development/tools/build-managers/cmake/check-improper-prefix-hook.sh
> @@ -1,9 +1,9 @@
> -cmakePcfileCheckPhase() {
> +cmakeImproperPrefixUsageCheckPhase() {
>      while IFS= read -rd $'\0' file; do
>          grepout=$(grep --line-number '}//nix/store' "$file" || true)
>          if [ -n "$grepout" ]; then
>              {
> -            echo "Broken paths found in a .pc file! $file"
> +            echo "Broken paths found in a file! $file"

Is the idea to generate a warning or to error completely?
