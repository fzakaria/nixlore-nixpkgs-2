From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 22:49:44 +0000
Message-ID: <205190.rc1044896475@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044896475
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,174 @@
> [...]
> +  inherit (lib.generators)
> +    toPretty
> +    ;
> +
> +  pretty = toPretty { multiline = false; };
> +
> +  # Returns true if the value is a valid subpath string, otherwise throws an error
> +  validSubpathString = value: errorPrefix:

This function works for relative paths in general as it doesn't go into components.

```suggestion
  isValidRelativePath = value: errorPrefix:
```
