From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.simpleOptions: new function to simplify options declaration
Date: Wed, 31 May 2023 18:25:26 +0000
Message-ID: <234990.rc1212132498@nixpkgs.nixlore.dev>
In-Reply-To: <234990.patch.392f095b4c34@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev> <234990.patch.392f095b4c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990#discussion_r1212132498
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/simple-options.nix b/lib/simple-options.nix
> @@ -0,0 +1,89 @@
> [...]
> +      if builtins.typeOf optName    != "string"
> +        then builtins.throw ''optName must be a string, instead it is a ${builtins.typeOf optName}, breadcrumb: ${builtins.concatStringsSep "." breadcrumb}'' else
> +      if builtins.typeOf optDef     != "set"
> +        then builtins.throw ''optDef must be a attrset, instead it is a ${builtins.typeOf optDef}, breadcrumb: ${builtins.concatStringsSep "." breadcrumb}, optName: ${optName}'' else
> +      if builtins.hasAttr typeAttr optDef
> +        then optDef else
> +      if builtins.hasAttr attrAttr optDef
> +        then builtins.removeAttrs optDef [attrAttr] // { type = lib.types.attrsOf   (toType    (breadcrumb ++ [optName attrAttr]) optDef."${attrAttr}");} else

I would recommend `lazyAttrsOf`, which supports more definitions without causing infinite recursion. The only reason to use `attrsOf` is `mkIf`, but `mkIf` does not really add anything to an `attrsOf` definition, as it is no lazier than `optionalAttrs` would be in this case, iirc. It is not used as often as `attrsOf` though, because in many cases it isn't necessary, and even if it is, people just give up because the infinite recursion is hard to debug.
