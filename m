From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Fri, 25 Feb 2022 18:18:27 +0000
Message-ID: <156533.rc814992732@nixpkgs.nixlore.dev>
In-Reply-To: <156533.patch.c4b38702e59e@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.patch.c4b38702e59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r814992732
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -475,26 +474,54 @@ rec {
> [...]
> -          else if nrOptions != 0 then
> -            let
> -              firstOption = findFirst (m: isOption m.options) "" decls;
> -              firstNonOption = findFirst (m: !isOption m.options) "" decls;
> -            in
> -              throw "The option `${showOption loc}' in `${firstOption._file}' is a prefix of options in `${firstNonOption._file}'."
> +          else if optionDecls != [] then
> +              if (lib.head optionDecls).options.type.name == "submodule"

This leads to a different error depending on module order. E.g.
```nix
let
  lib = import ./lib;
in lib.evalModules {
  modules = [
    {
      _file = "a.nix";
      options.foo = lib.mkOption {
        type = lib.types.submoduleWith { modules = []; };
      };
    }
    {
      _file = "b.nix";
      options.foo = lib.mkOption {
        type = lib.types.int;
      };
    }
    {
      _file = "c.nix";
      options.foo.bar = lib.mkOption {
        type = lib.types.str;
      };
    }
  ];
}
```

gives

```
error: The option `foo' in `b.nix' is a prefix of options in `c.nix'.
(use '--show-trace' to show detailed location information)
```

While

```nix
let
  lib = import ./lib;
in lib.evalModules {
  modules = [
    {
      _file = "b.nix";
      options.foo = lib.mkOption {
        type = lib.types.int;
      };
    }
    {
      _file = "a.nix";
      options.foo = lib.mkOption {
        type = lib.types.submoduleWith { modules = []; };
      };
    }
    {
      _file = "c.nix";
      options.foo.bar = lib.mkOption {
        type = lib.types.str;
      };
    }
  ];
}
```

gives

```
error: The option `foo' in `b.nix' is already declared in `c.nix' and `a.nix'.
(use '--show-trace' to show detailed location information)
```

Not yet sure what the best error to throw is in such a case
