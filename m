From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: optimize setAttrByPath and cleaup imports
Date: Mon, 23 Aug 2021 22:14:23 +0000
Message-ID: <134969.rc694344693@nixpkgs.nixlore.dev>
In-Reply-To: <134969.rc693569457@nixpkgs.nixlore.dev>
References: <134969@nixpkgs.nixlore.dev> <134969.rc693569457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134969#discussion_r694344693
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -56,9 +56,7 @@ rec {
>    */
>    setAttrByPath = attrPath: value:
>      if attrPath == [] then value
> -    else listToAttrs
> -      [ { name = head attrPath; value = setAttrByPath (tail attrPath) value; } ];
> -
> +    else foldr (name: value: { ${name} = value; }) value attrPath;

Some of the list items could be bottom (`abort`, loop, etc) and lazy construction of these sets could avoid it.
It could be a separate function, so call sites can opt into strictness. It seems safe to assume that performance will improve with that.
For performance testing you could replace it of course, but I don't want to risk it, because some user functions may depend on its laziness.
