From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: add mapAttrByPath function
Date: Mon, 15 Nov 2021 13:50:13 +0000
Message-ID: <145952.rc749343357@nixpkgs.nixlore.dev>
In-Reply-To: <145952.patch.491bcd33387a@nixpkgs.nixlore.dev>
References: <145952@nixpkgs.nixlore.dev> <145952.patch.491bcd33387a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145952#discussion_r749343357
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

"map" functions generally don't throw, but return a value equal to the original value when the substructure is missing. E.g. `map throw [] == []`, `mapAttrs throw {} = {}`, so I would expect `mapAttrByPath ["x" throw] {} throw == {}`.
