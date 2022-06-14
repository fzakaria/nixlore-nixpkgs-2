From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submodule refactor
Date: Tue, 14 Jun 2022 09:44:59 +0000
Message-ID: <108833.rc896609264@nixpkgs.nixlore.dev>
In-Reply-To: <108833.patch.e1aa9a8ab5e3@nixpkgs.nixlore.dev>
References: <108833@nixpkgs.nixlore.dev> <108833.patch.e1aa9a8ab5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108833#discussion_r896609264
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -467,15 +467,10 @@ rec {
>        let
>          inherit (lib.modules) evalModules;
>  
> -        coerce = unify: value: if isFunction value
> -          then setFunctionArgs (args: unify (value args)) (functionArgs value)
> -          else unify (if shorthandOnlyDefinesConfig then { config = value; } else value);
> -
>          allModules = defs: modules ++ imap1 (n: { value, file }:

```suggestion
        allModules = defs: modules ++ map ({ value, file }:
```
