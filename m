From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attrsets: clarify that mapAttrs maps over *leaf* attrs
Date: Wed, 25 Jan 2023 02:53:14 +0000
Message-ID: <212189.rc1086160827@nixpkgs.nixlore.dev>
In-Reply-To: <212189.rc1085210852@nixpkgs.nixlore.dev>
References: <212189@nixpkgs.nixlore.dev> <212189.rc1085210852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212189#discussion_r1086160827
X-GitHub-Login: ghost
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

Thank you for noticing that!
