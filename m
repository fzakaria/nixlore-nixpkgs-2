From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Thu, 03 Mar 2022 18:10:39 +0000
Message-ID: <156533.rc818931298@nixpkgs.nixlore.dev>
In-Reply-To: <156533.patch.c4b38702e59e@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.patch.c4b38702e59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r818931298
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -474,26 +488,58 @@ rec {
> [...]
> +              # attrset.foo.bar, this could mean:
> +              #  a. option `bar` is only available in `attrset.foo`
> +              #  b. option `foo.bar` is available in all `attrset.*`
> +              #  c. reject and require "<name>" as a reminder that it behaves like (b).
> +              #  d. magically combine (a) and (c).
> +              # All of the above are merely syntax sugar though.
> +              then
> +                let opt = mergeOptionDecls loc (map optionTreeToOption decls);

After a lot of trial and error, trying to prove why `fixupOptionType` should be used here or not, I figured it out: It's needed for the sake of file locations in error messages. E.g. with
```nix
let lib = import ./lib;
in lib.evalModules {
  modules = [
    {
      _file = "a.nix";
      options.foo = lib.mkOption {
        type = lib.types.submodule {
          options.x = lib.mkOption {
            type = lib.types.int;
          };
        };
        default = {};
      };
    }
    {
      _file = "b.nix";
      options.foo.x = lib.mkOption {
        type = lib.types.str;
      };
    }
  ];
}
```
it currently produces this error:
```
$ nix-instantiate --eval -A config.foo.x
error: The option `foo.x' in `<unknown-file>' is already declared in `<unknown-file>'.
(use '--show-trace' to show detailed location information)
```
whereas with a `fixupOptionType` here, it's
```
error: The option `foo.x' in `a.nix' is already declared in `b.nix'.
(use '--show-trace' to show detailed location information)
```
would be good to have a test case for this
