From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules/mk*Module: give resulting modules meaningful keys
Date: Tue, 25 Jul 2023 09:05:13 +0000
Message-ID: <245274.rc1273232501@nixpkgs.nixlore.dev>
In-Reply-To: <245274.rc1272870182@nixpkgs.nixlore.dev>
References: <245274@nixpkgs.nixlore.dev> <245274.rc1272870182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245274#discussion_r1273232501
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1034,7 +1034,8 @@ let
>    */
>    mkRemovedOptionModule = optionName: replacementInstructions:
>      { options, ... }:
> -    { options = setAttrByPath optionName (mkOption {
> +    { key = "lib/modules.nix#mkRemovedOptionModule-${showOption optionName}";

`_file` is for error messages.

By setting `_file` we would hide the importing module's `_file`, which is the `_file` we actually want in error messages.
Usually we have
```nix
# foo.nix
{
  imports = [ (mkRemovedOptionModule [ "bar" ]) ];
}
```

and then `error in foo.nix` is more useful than `error in lib/modules.nix` or `error in removed option bar`.

So we should only set `key`.
