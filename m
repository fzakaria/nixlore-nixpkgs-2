From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft for overlays using flake.nix `outputs.flakeModule`
Date: Tue, 21 Mar 2023 23:42:27 +0000
Message-ID: <222155.rc1144092447@nixpkgs.nixlore.dev>
In-Reply-To: <222155.patch.2613e69a8342@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev> <222155.patch.2613e69a8342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155#discussion_r1144092447
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flakeModule.nix b/flakeModule.nix
> @@ -0,0 +1,51 @@
> [...]
> +    name = "nixpkgsOverlay";
> +    description = "A nixpkgs overlay function";
> +    descriptionClass = "noun";
> +    check = lib.isFunction;
> +    merge = _loc: defs:
> +      let
> +        logWarning =
> +          if builtins.length defs > 1

If you could implement support for `mkOrder`, that'd be awesome, but otherwise, I'd be ok to just note this and consider this to be MVP.

```suggestion
          # TODO: do not warn when lib.mkOrder/mkBefore/mkAfter are used unambiguously
          if builtins.length defs > 1
```
