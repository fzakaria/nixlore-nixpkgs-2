From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.simpleOptions: new function to simplify options declaration
Date: Wed, 31 May 2023 18:34:52 +0000
Message-ID: <234990.rc1212145355@nixpkgs.nixlore.dev>
In-Reply-To: <234990.patch.392f095b4c34@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev> <234990.patch.392f095b4c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990#discussion_r1212145355
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/simple-options.nix b/lib/simple-options.nix
> @@ -0,0 +1,89 @@
> [...]
> +  listAttr ? "listOf",
> +  subMAttr ? "options",
> +  typeAttr ? "type",
> +  debug    ? false,
> +  ...
> +}:
> +module:
> +let

```suggestion
let
  inherit (lib) mkOption concatStringsSep attrNames;
```

A bit more readable, plus this saves some `.` lookups where you would otherwise have to write (`builtins.`), leaving only the double array index that would otherwise be spent on `builtins` anyway.
Extend the list of identifiers to remove the other lookups as well.
