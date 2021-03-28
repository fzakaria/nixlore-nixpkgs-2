From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/setup.sh: fix consumeEntire in bash5
Date: Sun, 28 Mar 2021 16:41:36 +0000
Message-ID: <108101.rc602901478@nixpkgs.nixlore.dev>
In-Reply-To: <108101.patch.5df323e12c53@nixpkgs.nixlore.dev>
References: <108101@nixpkgs.nixlore.dev> <108101.patch.5df323e12c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108101#discussion_r602901478
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -710,8 +710,9 @@ substituteStream() {
> [...]
>  
>  consumeEntire() {
> -    # read returns non-0 on EOF, so we want read to fail
> -    if IFS='' read -r -N 2147483647 $1; then
> +    # read returns 0 when delimiter \x04 (EOF) is found
> +    # if we don’t find it, we haven’t gotten all of the data yet
> +    if ! IFS='' read -r -d $'\x04' $1; then
>          echo "consumeEntire(): ERROR: Input null bytes, won't process" >&2

This doesn’t actually reject null bytes as claimed, nor does it preserve them, since Bash is not capable of storing a null byte in a variable. How about `-d ''`?
