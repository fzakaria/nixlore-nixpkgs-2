From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attrsets: clarify that mapAttrs maps over *leaf* attrs
Date: Tue, 24 Jan 2023 12:06:54 +0000
Message-ID: <212189.rc1085210852@nixpkgs.nixlore.dev>
In-Reply-To: <212189.patch.a4e3e1625821@nixpkgs.nixlore.dev>
References: <212189@nixpkgs.nixlore.dev> <212189.patch.a4e3e1625821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212189#discussion_r1085210852
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -480,8 +480,10 @@ rec {
> [...]
>  
>    /* Like `mapAttrs`, except that it recursively applies itself to
> -     attribute sets.  Also, the first argument of the argument
> -     function is a *list* of the names of the containing attributes.
> +     the *leaf* attributes of a potentially-nested attribute set:
> +     the second argument of the function will never be an attrset.
> +     Also, the first argument of the argument function is a *list*
> +     of the names of the containing attributes.

```suggestion
     of the attribute names that form the path to the leaf attribute.

     For a function that gives you control over what counts as a leaf,
     see `mapAttrsRecursiveCond`.
```
