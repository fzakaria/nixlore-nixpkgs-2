From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: optimize setAttrByPath and cleaup imports
Date: Mon, 23 Aug 2021 21:05:52 +0000
Message-ID: <134969.rc694308556@nixpkgs.nixlore.dev>
In-Reply-To: <134969.rc693569457@nixpkgs.nixlore.dev>
References: <134969@nixpkgs.nixlore.dev> <134969.rc693569457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134969#discussion_r694308556
X-GitHub-Login: polykernel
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

I didn't consider the overhead of function calls and envs(I definite have more to learn). I have updated the implementation to inline `foldr`.
