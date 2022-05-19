From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.types: Add deferredModule
Date: Thu, 19 May 2022 13:41:11 +0000
Message-ID: <163617.rc877071240@nixpkgs.nixlore.dev>
In-Reply-To: <163617.rc877064559@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev> <163617.rc877064559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617#discussion_r877071240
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

And how about also allowing lists of modules, instead of just a single one
