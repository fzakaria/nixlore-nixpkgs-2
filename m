From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Mon, 17 Aug 2020 22:45:16 +0000
Message-ID: <89572.rc471814902@nixpkgs.nixlore.dev>
In-Reply-To: <89572.patch.52f673320339@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.patch.52f673320339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r471814902
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -6,41 +6,116 @@ let
> [...]
> +    else if isList v      then (concatMapStringsSep "\n  " (toConf n) v)
> +    else throw (traceSeq v "services.unbound.settings: : unexpected type");
> +
> +  clauseConf = clause: conf: if conf == { } then "" else
> +    (concatStringsSep "\n  " (
> +      ["${clause}:"] ++ (
> +        mapAttrsToList toConf (
> +          filterAttrs (_: v: v != null) conf

You filter out `null`'s, but the type doesn't allow nulls to begin with. So you can either remove this filter or adjust the type to allow `null`.
