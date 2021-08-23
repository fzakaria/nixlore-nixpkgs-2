From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: optimize setAttrByPath and cleaup imports
Date: Mon, 23 Aug 2021 21:46:45 +0000
Message-ID: <134969.rc694331452@nixpkgs.nixlore.dev>
In-Reply-To: <134969.patch.3f4ce46a4702@nixpkgs.nixlore.dev>
References: <134969@nixpkgs.nixlore.dev> <134969.patch.3f4ce46a4702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134969#discussion_r694331452
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -55,10 +55,13 @@ rec {
> [...]
>    setAttrByPath = attrPath: value:
> -    if attrPath == [] then value
> -    else listToAttrs
> -      [ { name = head attrPath; value = setAttrByPath (tail attrPath) value; } ];
> -
> +    let
> +      len = length attrPath;
> +      foldr = n:

It isn't really `foldr` anymore. How about `atDepth`?
