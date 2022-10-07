From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/options/showOption: fix quoting of attr-names that are not identifiers
Date: Fri, 07 Oct 2022 08:09:17 +0000
Message-ID: <194035.rc989814221@nixpkgs.nixlore.dev>
In-Reply-To: <194035.rc989475067@nixpkgs.nixlore.dev>
References: <194035@nixpkgs.nixlore.dev> <194035.rc989475067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194035#discussion_r989814221
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -616,8 +616,8 @@ rec {
>        descriptionClass = "composite";
>        check = isFunction;
>        merge = loc: defs:
> -        fnArgs: (mergeDefinitions (loc ++ [ "[function body]" ]) elemType (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs)).mergedValue;
> -      getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "[function body]" ]);
> +        fnArgs: (mergeDefinitions (loc ++ [ "<function body>" ]) elemType (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs)).mergedValue;
> +      getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "<function body>" ]);

Done.
