From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cmake: make check-pc-files hook also check .cmake files
Date: Mon, 07 Aug 2023 13:53:41 +0000
Message-ID: <247474.rc1285900187@nixpkgs.nixlore.dev>
In-Reply-To: <247474.rc1285260798@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev> <247474.rc1285260798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474#discussion_r1285900187
X-GitHub-Login: chayleaf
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

the original commit had "exit 1" and I didn't touch that, and I do agree it's better to error out as warnings may be ignored by maintainers who don't look at build logs
