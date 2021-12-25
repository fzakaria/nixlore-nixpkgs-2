From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/modules: optimize byName
Date: Sat, 25 Dec 2021 00:22:42 +0000
Message-ID: <152046.rc775092024@nixpkgs.nixlore.dev>
In-Reply-To: <152046.patch.0de4ecff8cbe@nixpkgs.nixlore.dev>
References: <152046@nixpkgs.nixlore.dev> <152046.patch.0de4ecff8cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152046#discussion_r775092024
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -442,7 +443,8 @@ rec {
> [...]
>        */
>        byName = attr: f: modules:
> -        foldl' (acc: module:
> +        zipAttrsWith (n: concatLists)
> +          (map (module:
>                if !(builtins.isAttrs module.${attr}) then
>                  throw ''
>                    You're trying to declare a value of type `${builtins.typeOf module.${attr}}'

This function is used on both `options` and `config`, yet the message is the same. This can't be right.
While not your fault, perhaps the function should be duplicated, specializing for `config` and `options` respectively.
