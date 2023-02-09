From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 09 Feb 2023 20:25:39 +0000
Message-ID: <197547.rc1101984109@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1101984109
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -342,28 +347,52 @@ rec {
> [...]
> -  collectModules = let
> +  collectModules = class: let
>  
>        # Like unifyModuleSyntax, but also imports paths and calls functions if necessary
>        loadModule = args: fallbackFile: fallbackKey: m:
> -        if isFunction m || isAttrs m then
> +        if isFunction m then
>            unifyModuleSyntax fallbackFile fallbackKey (applyModuleArgsIfFunction fallbackKey m args)

If there are no other uses of `applyModuleArgsIfFunction`, we should probably deprecate it and define it locally here instead. Because with the `isFunction` check here, the `IfFunction` functionality is always triggered. While for the below `isAttrs` branch, this function never does anything and can be omitted.
