From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.simpleOptions: new function to simplify options declaration
Date: Wed, 31 May 2023 18:27:53 +0000
Message-ID: <234990.rc1212135938@nixpkgs.nixlore.dev>
In-Reply-To: <234990.patch.392f095b4c34@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev> <234990.patch.392f095b4c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990#discussion_r1212135938
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/simple-options.nix b/lib/simple-options.nix
> @@ -0,0 +1,89 @@
> [...]
> +  toType    = breadcrumb: type:
> +    let result =
> +      if builtins.typeOf breadcrumb != "list"
> +        then builtins.throw ''breadcrumb must be a list, instead it is a ${builtins.typeOf breadcrumb}'' else
> +      if builtins.typeOf type       != "set"
> +        then builtins.throw ''type must be a attrset, instead it is a ${builtins.typeOf type}, breadcrumb: ${builtins.concatStringsSep "." breadcrumb}'' else
> +      if builtins.hasAttr "_type" type
> +        then type else

```suggestion
      type._type or (
```

This is also a micro-optimization: fewer function calls.
I have to admit that I haven't measured it though.
