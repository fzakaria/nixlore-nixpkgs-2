From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list configureFlags
Date: Wed, 18 May 2022 17:20:08 +0000
Message-ID: <173172.rc876154764@nixpkgs.nixlore.dev>
In-Reply-To: <173172.patch.6d54fe622d9f@nixpkgs.nixlore.dev>
References: <173172@nixpkgs.nixlore.dev> <173172.patch.6d54fe622d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173172#discussion_r876154764
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -331,8 +331,8 @@ else let
>  
>        # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck
>        configureFlags = let inherit (lib) optional elem; in
> -        (/**/ if lib.isString configureFlags then [configureFlags]
> -         else if configureFlags == null      then []
> +        (/**/ if lib.isString configureFlags then lib.warn "String 'configureFlags' is deprecated and will be removed in release 23.05. Please use a list of strings. ${pos.file}" [configureFlags]
> +         else if configureFlags == null      then lib.warn "Null 'configureFlags' is deprecated and will be removed in release 23.05. Please use a empty list instead '[]'. ${pos.file}" []

```suggestion
        (/**/ if lib.isString configureFlags then lib.warn "String 'configureFlags' is deprecated and will be removed in release 23.05. Please use a list of strings. Derivation name: ${derivationArg.name }, file: ${pos.file or "unknown file"}" [configureFlags]
         else if configureFlags == null      then lib.warn "Null 'configureFlags' is deprecated and will be removed in release 23.05. Please use a empty list instead '[]'. Derivation name: ${derivationArg.name}, file: ${pos.file or "unknown file"" []
```

^ we can't assume a non-null `pos`.

also, having the name may be helpful.
