From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Mon, 28 Feb 2022 23:52:48 +0000
Message-ID: <156533.rc816341556@nixpkgs.nixlore.dev>
In-Reply-To: <156533.patch.20506699226b@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.patch.20506699226b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r816341556
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -608,7 +608,11 @@ rec {
> [...]
>                else throw "A submoduleWith option is declared multiple times with the same specialArgs \"${toString (attrNames intersecting)}\"";
>              shorthandOnlyDefinesConfig =
> -              if lhs.shorthandOnlyDefinesConfig == rhs.shorthandOnlyDefinesConfig
> +              if lhs.shorthandOnlyDefinesConfig == null
> +              then rhs.shorthandOnlyDefinesConfig
> +              else if rhs.shorthandOnlyDefinesConfig == null
> +              then lhs.shorthandOnlyDefinesConfig
> +              else if lhs.shorthandOnlyDefinesConfig == rhs.shorthandOnlyDefinesConfig

Since `null` is now an allowed value, we should also define its semantics and document it. The semantics should be that if this value is needed to make a decision and it's `null`, an error is thrown. This means that if you do any shorthand definitions, you should get an error, unless another option declaration specifies the value of `shorthandOnlyDefinesConfig`, e.g. whereas

```nix
let
  lib = import ./lib;
in lib.evalModules {
  modules = [
    {
      options.foo = lib.mkOption {
        type = lib.types.submoduleWith {
          modules = [];
          shorthandOnlyDefinesConfig = null;
        };
      };

      config.foo.bar = 10;
    }
  ];
}
```

with this PR currently throws
```
error: value is null while a Boolean was expected

       at /home/infinisil/src/nixpkgs/lib/types.nix:538:23:

          537|           then setFunctionArgs (args: unify (value args)) (functionArgs value)
          538|           else unify (if shorthandOnlyDefinesConfig then { config = value; } else value);
             |                       ^
          539|
(use '--show-trace' to show detailed location information)
```

it should instead be something like

```
error: shorthandOnlyDefinesConfig is null
(use '--show-trace' to show detailed location information)
```
