From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Sun, 27 Jun 2021 03:18:10 +0000
Message-ID: <127736.rc659254789@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc659186931@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc659186931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r659254789
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/move-docs.sh b/pkgs/build-support/setup-hooks/move-docs.sh
> @@ -6,18 +6,17 @@ preFixupHooks+=(_moveToShare)
>  
>  _moveToShare() {
>      forceShare=${forceShare:=man doc info}
> -    if [ -z "$forceShare" -o -z "$out" ]; then return; fi
> +    if [[ -z "$forceShare" || -z "$out" ]]; then return; fi

I would tend to quote whenever possible to offer a consistent way of doing things. A little bit like the use of `const` and `var` in other languages. So that when the quotes are missing, it means the reader should really pay attention.
