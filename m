From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.types: Add deferredModule
Date: Thu, 19 May 2022 14:32:43 +0000
Message-ID: <163617.rc877142070@nixpkgs.nixlore.dev>
In-Reply-To: <163617.rc877064559@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev> <163617.rc877064559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617#discussion_r877142070
X-GitHub-Login: roberth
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

> paths

done

> lists

This should be covered by `lib.mkMerge`. I don't expect lists to be common enough to warrant the duplication.
