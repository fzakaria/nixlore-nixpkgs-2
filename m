From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: optimize setAttrByPath and cleaup imports
Date: Sun, 22 Aug 2021 22:55:52 +0000
Message-ID: <134969.rc693569457@nixpkgs.nixlore.dev>
In-Reply-To: <134969.patch.3f4ce46a4702@nixpkgs.nixlore.dev>
References: <134969@nixpkgs.nixlore.dev> <134969.patch.3f4ce46a4702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134969#discussion_r693569457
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

GitHub ate my review comment for this line :(, so here's my second attempt.

`foldr` is not a builtin, so this is now causing a lot of allocation of envs (data structure representing the lexical scope). You could try inlining the `foldr` definition and then optimize that. I suspect that may push more if not most of the evaluation stats into the negative percentages.
