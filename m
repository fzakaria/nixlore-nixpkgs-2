From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Submodules need a default value
Date: Wed, 23 Feb 2022 19:01:55 +0000
Message-ID: <161566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161566
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Unconfigured submodules don't work unless they specify a default, which should always be `{ }` to avoid surprises.

### Steps To Reproduce

```
nix-repl> (lib.evalModules { modules = [ ({ lib, ... }: { options.it = lib.mkOption { type = lib.types.submodule {}; }; }) ]; }).config
{ it = «error: error: The option `it' is used but not defined.»; }

```

### Expected behavior

The module system is clever enough to figure out that modules have their own defaults and are always attrsets, making `{ }` the obvious default.

### Possible implementation

This works, but it's too broad.

```diff
diff --git a/lib/modules.nix b/lib/modules.nix
index e9fc1007fc2..80da5e51e36 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -649,6 +649,8 @@ rec {
         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
         else let allInvalid = filter (def: ! type.check def.value) defsFinal;
         in throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
+      else if type.emptyValue?value then
+        type.emptyValue.value
       else
         # (nixos-option detects this specific error message and gives it special
         # handling.  If changed here, please change it there too.)
```

Perhaps `defaultValue` should be added to types, or `emptyValue` could be renamed.

### Additional context

https://github.com/NixOS/nixops/pull/1508#issuecomment-1049093934

### Notify maintainers

@Infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161566
