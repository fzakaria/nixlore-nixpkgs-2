From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Fri, 31 Mar 2023 09:31:15 +0000
Message-ID: <197547.rc1154251829@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1101984109@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1101984109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1154251829
X-GitHub-Login: roberth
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

The public name will have a deprecation warning first.
I've extracted the business part of it into a new let binding that's scoped to the file for now, but there's also another use in the last `else` clause below.
We'll have a bit more freedom when the deprecation warnings will be live.
