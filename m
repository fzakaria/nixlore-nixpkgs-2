From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/setup.sh: fix consumeEntire in bash5
Date: Fri, 01 Jan 2021 06:29:20 +0000
Message-ID: <108101.rc550737548@nixpkgs.nixlore.dev>
In-Reply-To: <108101.patch.5df323e12c53@nixpkgs.nixlore.dev>
References: <108101@nixpkgs.nixlore.dev> <108101.patch.5df323e12c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108101#discussion_r550737548
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -711,7 +711,7 @@ substituteStream() {
>  
>  consumeEntire() {
>      # read returns non-0 on EOF, so we want read to fail
> -    if IFS='' read -r -N 0 $1; then
> +    if IFS='' read -r -N 2147483647 $1; then

comment on this magic number perhaps?
