From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 09 Feb 2023 20:23:39 +0000
Message-ID: <197547.rc1101982377@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1101982377
X-GitHub-Login: infinisil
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

This is new functionality, I'm not sure I like this idea. For readers of this comment, this is the associated test case for a module that now works:
```nix
{
  imports = [ (lib.mkIf true { enable = true; }) ];
}
```

This adds another type of module that's valid, in addition to files, attribute sets with specific keys, attribute sets with arbitrary keys (implicit `config`), functions returning such attribute sets.

It's also a bit weird in that `mkIf` and `mkForce` (and co.) are only available under `lib`, which wouldn't even be in scope in e.g. a standalone file containing such a module. So this module type is strictly only useful when you already have a `lib` in scope (this also irks me a bit because `lib` contains part of the module system API, and it potentially leads [to problems](https://github.com/NixOS/nixpkgs/pull/98952) if you mix multiple versions of it).
