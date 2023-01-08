From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.attrsets: Add genAttrs'
Date: Sun, 08 Jan 2023 23:02:09 +0000
Message-ID: <209376.rc1064216735@nixpkgs.nixlore.dev>
In-Reply-To: <209376.rc1064203351@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev> <209376.rc1064203351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376#discussion_r1064216735
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -534,23 +534,42 @@ rec {
> [...]
> +    f:
> +    # The list of strings to map
> +    list:
> +    listToAttrs (map (n: nameValuePair n (f n)) list);
> +
> +  # DEPRECATED
> +  genAttrs = lib.warn
> +    "lib.genAttrs is deprecated, use lib.mapListToAttrs instead" (flip mapListToAttrs);

It might indeed be good to deprecate it at a later time, such as with a release, and leave it as an action item commented as such for later. 

Not deprecating _ever_ because it's used doesn't make much sense to me though, as the name isn't indicative of its purpose in typical functional programming terms, and the parameter ordering as-is honestly doesn't make sense -- it's not consistent with the rest of the `lib.attrsets` functions, and afaik, it's rather standard to have the applied data after any function parameters for higher-order functions in reflection of a typed lambda calculus
