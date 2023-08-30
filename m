From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: freeform options
Date: Wed, 30 Aug 2023 04:44:24 +0000
Message-ID: <250538.rc1309648753@nixpkgs.nixlore.dev>
In-Reply-To: <250538.patch.b07ce6f8994f@nixpkgs.nixlore.dev>
References: <250538@nixpkgs.nixlore.dev> <250538.patch.b07ce6f8994f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250538#discussion_r1309648753
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -6,6 +6,13 @@ let
> [...]
>    opt = options.services.kubernetes;
>  
> +  renderArg = v:
> +    if isList v
> +    then concatStringsSep "," v
> +    else if isBool v
> +    then boolToString v
> +    else toString v;

Sure we want a generic fallthrough to `toString` here over an error? 

Also I tend to do these like "we have case statements at home," don't know if you care :smile_cat: 

```
  renderArg = v: let
    cases = {
      string = toString;
      float = toString;
      int = toString;
      list = lib.concatMapStringsSep "," renderArg;
    };
    type = builtins.typeOf v;
    default = throw "Unhandled type ${type} in renderArg";
  in (cases.${type} or default) v;
```

What I like about naming this is that each of the freeForm option types should be covered by the switches, and we should be good (or have at least thought about each option)
