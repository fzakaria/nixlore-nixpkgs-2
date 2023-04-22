From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bootspec: adopt the merged RFC-0125
Date: Sat, 22 Apr 2023 16:03:08 +0000
Message-ID: <224489.rc1174432669@nixpkgs.nixlore.dev>
In-Reply-To: <224489.patch.29533cdf4939@nixpkgs.nixlore.dev>
References: <224489@nixpkgs.nixlore.dev> <224489.patch.29533cdf4939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224489#discussion_r1174432669
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
> @@ -79,9 +75,16 @@ let
>  in
>  {
>    options.boot.bootspec = {
> -    enable = lib.mkEnableOption (lib.mdDoc "Enable generation of RFC-0125 bootspec in $system/bootspec, e.g. /run/current-system/bootspec");
> +    enable = lib.mkEnableOption "the generation of RFC-0125 bootspec in $system/boot.json, e.g. /run/current-system/boot.json"
> +      // { default = true; internal = true; };
> +    enableValidation = lib.mkEnableOption (''the validation of bootspec documents for each build.

```
warning: option boot.bootspec.enableValidation description uses DocBook
```

This also looks to be the case with `boot.bootspec.enable`...?

EDIT: I guess it doesn't matter for `boot.bootspec.enable` since it's internal and thus hidden from generated docs, but if we ever decide to unhide it, that will need to be fixed, so might as well do it now IMHO.
