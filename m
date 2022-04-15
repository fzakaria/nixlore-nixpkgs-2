From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weird extendModules behaviour when used inside a submodule
Date: Fri, 15 Apr 2022 09:02:38 +0000
Message-ID: <168767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168767
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When `extendModules` is used inside a submodule, strange collisions / "not defined" errors can happen

### Steps To Reproduce
Steps to reproduce the behavior:
1. From this flake:
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs";
  outputs = {
    self,
    nixpkgs,
  }:
    with nixpkgs.lib; {
      lib.thing = evalModules {
        modules = [
          ({
            lib,
            extendModules,
            ...
          }: {
            options.sub = mkOption {
              default = {};
              type = types.submodule ({
                config,
                extendModules,
                ...
              }: {
                options.value = mkOption {
                  type = types.int;
                };

                options.specialisation = mkOption {
                  default = {};
                  inherit
                  (extendModules {
                    modules = [{specialisation = mkOverride 0 {};}];
                  })
                  type
                  ;
                };
              });
            };
          })
          {config.sub.value = 1;}
        ];
      };
    };
}

```
2. If we do `nix eval '.#lib.thing.config.sub.specialisation.value'`, we get:
```
error: The option `sub.specialisation.value' is used but not defined.
```
3. But if we add `{config.sub.specialisation.value = mkDefault 2;}` to the modules of `evalModules`, we get:
```
1
```
So from my understanding it wrongly assumes that the option isn't defined since it's not defined at the local level, but if defined locally still gets the global value afterwards.

4. Weirdly enough, if we add `{config.sub.specialisation.value = 2;}` instead (without the `mkDefault`), we get:
```
error: The option `sub.specialisation.value' has conflicting definition values:
       - In `<unknown-file>': 1
       - In `<unknown-file>': 2
```
But doing it in the same module as the setting of `config.sub.value` doesn't yield this error, and correctly reports back 2.

### Expected behavior

- Just setting `config.sub.value = 1` should be enough for `sub.specialisation.value == 1`.
- Also setting `config.sub.specialisation.value = 2` either in the same module or in another one should set the specialised value to 2.

### Additional context

The usecase I have for this is that I'm developing a deployment tool. At the top-level we define an attrset of nodes, whose configurations are submodules. I would like to have specialisation support at the node level, and came across `extendModules` by reading how NixOS does it.

### Notify maintainers

@roberth as the creator of `extendModules` (thank you a lot for that, by the way!)

### Metadata

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168767
