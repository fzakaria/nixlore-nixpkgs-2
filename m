From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: fix rendering of options with only a defaultText
Date: Sat, 06 May 2023 15:01:55 +0000
Message-ID: <230353.rc1186708542@nixpkgs.nixlore.dev>
In-Reply-To: <230353.patch.7cd5b9a6e8c3@nixpkgs.nixlore.dev>
References: <230353@nixpkgs.nixlore.dev> <230353.patch.7cd5b9a6e8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230353#discussion_r1186708542
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -280,7 +280,7 @@ rec {
>                renderOptionValue opt.example
>              );
>          }
> -        // optionalAttrs (opt ? default) {
> +        // optionalAttrs (opt ? defaultText || opt ? default) {
>            default =
>              builtins.addErrorContext "while evaluating the default value of option `${name}`" (

```suggestion
            builtins.addErrorContext "while evaluating the ${if opt?defaultText then "defaultText" else "default value"} of option `${name}`" (
```
