From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Mon, 08 Mar 2021 19:14:06 +0000
Message-ID: <104712.rc589680317@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc589656985@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc589656985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r589680317
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +      { name = "wfuzz"; expressionPath = ./wfuzz.nix; needsPackage = true; }
> +    ];
> +
> +  scopedWordlists = lib.makeScope pkgs.newScope (self: with self;
> +    let _packageWithLinkCommandFrom = acc: datum:
> +      # Some wordlists are based on an already existing `nixpkgs` package; Pass it as parameter of the expression.
> +      let parameters = {}
> +        // lib.optionalAttrs ((builtins.elem "needsPackage" (builtins.attrNames datum)) && datum.needsPackage) { ${datum.name} = pkgs.${datum.name}; };

```suggestion
    let _packageWithLinkCommandFrom = acc: datum@{ needsPackage ? false, ... }:
      # Some wordlists are based on an already existing `nixpkgs` package; Pass it as parameter of the expression.
      let parameters = lib.optionalAttrs needsPackage { ${datum.name} = pkgs.${datum.name}; };
```
