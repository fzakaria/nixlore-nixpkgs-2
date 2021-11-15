From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrByPath function
Date: Mon, 15 Nov 2021 17:47:32 +0000
Message-ID: <145952.rc749552829@nixpkgs.nixlore.dev>
In-Reply-To: <145952.rc749343357@nixpkgs.nixlore.dev>
References: <145952@nixpkgs.nixlore.dev> <145952.rc749343357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145952#discussion_r749552829
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -74,10 +74,34 @@ rec {
> [...]
> +          f set
> +        else
> +          if set ? ${head attrPath} then
> +            set // {
> +              ${head attrPath} = recur (tail attrPath) set.${head attrPath};
> +            }
> +          else
> +            abort errorMsg;

You can take advantage of `attrPath` in the error message, to show the missing/wrongly typed attribute name and to compute the path that lead up to it (using the original `attrPath`; need to un-shadow the original `attrPath` argument).

This won't cost performance because everything you need is already in scope if you fix the shadowing.
