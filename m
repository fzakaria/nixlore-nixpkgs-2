From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrset: various function optimizations
Date: Tue, 28 Dec 2021 03:00:41 +0000
Message-ID: <152392.rc775704761@nixpkgs.nixlore.dev>
In-Reply-To: <152392.rc775700710@nixpkgs.nixlore.dev>
References: <152392@nixpkgs.nixlore.dev> <152392.rc775700710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152392#discussion_r775704761
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -114,7 +114,7 @@ rec {
>         => [1 2]
>    */
>    catAttrs = builtins.catAttrs or
> -    (attr: l: concatLists (map (s: if s ? ${attr} then [s.${attr}] else []) l));
> +    (attr: concatMap (s: if s ? ${attr} then [s.${attr}] else []));

nix could be doing this kind of env elision automatically. we'll see if we can fit it into our optimization system and check whether it makes a difference on nixpkgs :)
