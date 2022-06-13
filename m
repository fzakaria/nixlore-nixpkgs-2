From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.types: Add deferredModule
Date: Mon, 13 Jun 2022 21:09:41 +0000
Message-ID: <163617.rc896138162@nixpkgs.nixlore.dev>
In-Reply-To: <163617.rc877064559@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev> <163617.rc877064559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617#discussion_r896138162
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -537,6 +537,14 @@ rec {
>        modules = toList modules;
>      };
>  
> +    # A module to be imported in some other part of the configuration.
> +    deferredModule = mkOptionType {
> +      name = "deferredModule";
> +      description = "module";
> +      check = t: isAttrs t || isFunction t;

> I suppose I'm not entirely opposed to returning a single module. Given my argumentation, do you still think I should do it? (or something else)

I haven't considered that, but I really do like that idea! By returning a single module we avoid lists in the type sense while keeping the input and output types the same, that's a :+1: :+1: from me! It also aligns with the type name of `types.deferredModule` instead of `types.deferredModule`**`s`**
