From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Stdenv setup test
Date: Wed, 18 Aug 2021 11:24:43 +0000
Message-ID: <132490.rc691145436@nixpkgs.nixlore.dev>
In-Reply-To: <132490.patch.2ae1bd800dd8@nixpkgs.nixlore.dev>
References: <132490@nixpkgs.nixlore.dev> <132490.patch.2ae1bd800dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132490#discussion_r691145436
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/move-docs.sh b/pkgs/build-support/setup-hooks/move-docs.sh
> @@ -6,7 +6,7 @@ preFixupHooks+=(_moveToShare)
>  
>  _moveToShare() {
>      forceShare=${forceShare:=man doc info}
> -    if [ -z "$forceShare" -o -z "$out" ]; then return; fi
> +    if [[ -z "$forceShare" || -z "$out" ]]; then return; fi

Wait, what exactly the first line here is supposed to do? It seems to check if `forceShare` is empty, and if so assign `man doc info` to it. Twice (once via default value assignment `:=`, second via the actual assignment). In any case, can `forceShare` ever be empty afterwards?
