From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btrbk: add module and test
Date: Sun, 20 Jun 2021 19:25:25 +0000
Message-ID: <127479.rc654978036@nixpkgs.nixlore.dev>
In-Reply-To: <127479.patch.72894352b89a@nixpkgs.nixlore.dev>
References: <127479@nixpkgs.nixlore.dev> <127479.patch.72894352b89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127479#discussion_r654978036
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -0,0 +1,221 @@
> [...]
> +  serviceEnabled = cfg.instances != { };
> +  attr2Lines = attr:
> +    let
> +      pairs = lib.attrsets.mapAttrsToList (name: value: { inherit name value; }) attr;
> +      isSubsection = value:
> +      if builtins.isAttrs value then true
> +      else if builtins.isString value then false
> +      else throw "invalid type in btrbk config ${builtins.typeOf value}";

```suggestion
        if builtins.isAttrs value then true
        else if builtins.isString value then false
        else throw "invalid type in btrbk config ${builtins.typeOf value}";
```
