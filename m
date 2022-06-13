From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Repeated use of `moduleType` or `(extendModules foo).type` in `attrsOf` can not use the `name` parameter.
Date: Mon, 13 Jun 2022 20:58:51 +0000
Message-ID: <177564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177564
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

For context, `moduleType` and `extendModules` duplicate the configuration namespace, but with user-defined modules added.

Extending the configuration more than once makes `name` throw a duplicate definition error.

### Steps To Reproduce

Suppose we have

```nix
{ config, moduleType, ... }: {
  options.variants = mkOption { type = attrsOf moduleType; };
  options.result = mkOption { type = str; };
}
```

then

```
variants.foo = { name, ... }: { result = name; }
```

will result in

```
variants.foo.result == "foo"
```

but

```
variants.foo.variants.bar = { name, ... }: { result = name; }
```

causes an error because `name` is redefined in the second level.


### Expected behavior

 - `name` does not throw an error.

 - All names can be used.



### Additional context

Discovered in https://github.com/NixOS/nixpkgs/pull/176557 `matrix` module.

This can be solved by defining `name` in specialArgs, or by making the parameter name configurable (creating PR in a minute).

### Notify maintainers

@infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177564
