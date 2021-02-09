From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: default = {} for submodule not respected
Date: Tue, 09 Feb 2021 09:55:44 +0000
Message-ID: <112494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112494
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Setting a submodule default value to `{}` does not actually result in an empty set. Setting no default value leads to the option being *not defined*, but using `default = {};` fills the set with attributes declared in its options.

**To Reproduce**
Minimal example configuration:
```nix
# config.nix
{ ... }:
let
  extension = { lib, ... }: {
    options = with lib; with types; {
      users.users = mkOption {
        type = attrsOf (submodule {
          options.foo = mkOption {
            description = "a foo extension for users";
            default = {};
            type = submodule {
              options = { bar = mkOption { type = str; }; };
            };
          };
        });
      };
    };
  };
in
{
  imports = [ extension ];

  users.users = {
    extended = {
      foo = { bar = "baz"; };
    };
    vanilla = {};
  };
}
```
```shell
$ nix repl -E 'import <nixpkgs/nixos> { configuration = ./config.nix; }'
nix-repl> config.users.users.extended.foo
{ bar = "baz"; }
nix-repl> config.users.users.vanilla.foo
{ bar = «error: The option `users.users.vanilla.foo.bar' is used but not defined.»; }
```
**Expected behavior**
```shell
$ nix repl -E 'import <nixpkgs/nixos> { configuration = ./config.nix; }'
nix-repl> config.users.users.extended.foo
{ bar = "baz"; }
nix-repl> config.users.users.vanilla.foo
{ }
```
**Additional context**

My use case is to extend `users.users.<name>` with a new submodule option (here `foo`), which should only be acted upon if a value is actually set. Following the NixOS manual there is no indication that `default = {}` will still populate the set. Not setting `default` does not help either, because there is no (obvious) way to check if a value has been set, since the `not defined` exception will trigger on evaluation.

Sure, the workaround is to just wrap the submodule in a `nullOr` type and `default = null`
```nix
mkOption {
  description = "a foo extension for users";
  default = null;
  type = nullOr (submodule {
    options = { bar = mkOption { type = str; }; };
  });
}
```
and check for `null` in the implementation.

This should at least be documented (which it is now, here...), but I'd much prefer that the behavior of `default = {}` was less surprising. I'd submit a PR but I'd need some hand holding to dig through `/lib/modules.nix`, because so far I could not find how exactly it comes that the default empty set is not the final value.

**Notify maintainers**
@Infinisil @danbst

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112494
