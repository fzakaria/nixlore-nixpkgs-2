From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.simpleOptions: new function to simplify options declaration
Date: Thu, 01 Jun 2023 05:22:00 +0000
Message-ID: <234990.rc1212585023@nixpkgs.nixlore.dev>
In-Reply-To: <234990.patch.392f095b4c34@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev> <234990.patch.392f095b4c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990#discussion_r1212585023
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/simple-options.nix b/lib/simple-options.nix
> @@ -0,0 +1,91 @@
> [...]
> +      if typeOf breadcrumb != "list"
> +        then throw ''breadcrumb must be a list, instead it is a ${typeOf breadcrumb}'' else
> +      if typeOf optName    != "string"
> +        then throw ''optName must be a string, instead it is a ${typeOf optName}, breadcrumb: ${concatStringsSep "." breadcrumb}'' else
> +      if typeOf optDef     != "set"
> +        then throw ''optDef must be a attrset, instead it is a ${typeOf optDef}, breadcrumb: ${concatStringsSep "." breadcrumb}, optName: ${optName}'' else
> +      if optDef ? ${typeAttr}
> +        then optDef else

```suggestion
        then removeAttrs optDef [typeAttr] // { type = optDef.${typeAttr}; } else    
```
