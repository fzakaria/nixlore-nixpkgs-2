From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 13 Feb 2023 09:42:01 +0000
Message-ID: <197547.rc1104210990@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1101982377@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1101982377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1104210990
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -342,28 +347,52 @@ rec {
> [...]
> -        if isFunction m || isAttrs m then
> +        if isFunction m then
>            unifyModuleSyntax fallbackFile fallbackKey (applyModuleArgsIfFunction fallbackKey m args)
> +        else if isAttrs m then
> +          if m._type or "module" == "module" then
> +            unifyModuleSyntax fallbackFile fallbackKey (applyModuleArgsIfFunction fallbackKey m args)
> +          else if m._type == "if" || m._type == "override" then
> +            loadModule args fallbackFile fallbackKey { config = m; }

This isn't new functionality; the test I added already worked before this change. Double checked :)

> irks

We should consider `mkIf` and friends to be a stable interface by now. They are little more than constructors, and I see no reason to change them in the future, unless we want to replace them by something that isn't the module system anymore. For what it's worth; this is basically off-topic considering there's no change in behavior here.
