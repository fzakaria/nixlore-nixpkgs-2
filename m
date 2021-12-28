From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrset: various function optimizations
Date: Tue, 28 Dec 2021 03:14:42 +0000
Message-ID: <152392.rc775707081@nixpkgs.nixlore.dev>
In-Reply-To: <152392.rc775700710@nixpkgs.nixlore.dev>
References: <152392@nixpkgs.nixlore.dev> <152392.rc775700710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152392#discussion_r775707081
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

yeah, every lambda requires one env allocation at this point. it's reasonably easy to elide envs for lambdas that don't use their parameters, but it's currently really hard to squash envs for curried functions. :( the analysis required to do this may be more expensive than just ignoring the problem.
