From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Fri, 25 Feb 2022 18:24:12 +0000
Message-ID: <156533.rc814996412@nixpkgs.nixlore.dev>
In-Reply-To: <156533.patch.c4b38702e59e@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.patch.c4b38702e59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r814996412
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -475,26 +474,54 @@ rec {
> [...]
> +      optionTreeToOption = decl:
> +        if isOption decl.options
> +        then decl
> +        else decl // {
> +            options = mkOption {
> +              type = types.submoduleWith {
> +                modules = [ { options = decl.options; } ];
> +              };

This leads to an error when a users option is declared with just `types.submodule`:

```nix
let
  lib = import ./lib;
in lib.evalModules {
  modules = [
    {
      _file = "a.nix";
      options.foo = lib.mkOption {
        type = lib.types.submodule {};
        default = {};
      };
    }
    {
      _file = "b.nix";
      options.foo.bar = lib.mkOption {
        type = lib.types.str;
      };
    }
  ];
}
```

gives

```
error: A submoduleWith option is declared multiple times with conflicting shorthandOnlyDefinesConfig values
(use '--show-trace' to show detailed location information)
```

Not sure if this can be fixed nicely or if it even makes sense.
