From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.types.functionTo` uses `elemType.name` instead of `elemType.description` in its description
Date: Sun, 02 Jan 2022 00:35:39 +0000
Message-ID: <153138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153138
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using an option with `lib.types.functionTo`, the type description references the nested type's name instead of its description. This can lead to type descriptions like "function that evaluates to a(n) functionTo".

### Steps To Reproduce
Nix expression to reproduce:

```nix
(with lib; evalModules {
  modules = [{
    options.foo = mkOption {
      type = with types; functionTo (functionTo str);
    };
  }];
}).options.foo.type.description
   ```

Reproduction in NixOS:

`nixos-option services.hoogle.packages`

### Expected behavior
The Nix expr should print something like "function that evaluates to a(n) function that evaluates to a(n) string".

The `nixos-option` command should print a type description like "function that evaluates to a(n) list of packages".

### Notify maintainers
@Scriptkiddi @edolstra @nbp @infinisil

### Metadata
```console
❯ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.5.1`
 - channels(lily): `"darwin, home-manager"`
 - channels(root): `"nixpkgs-21.11pre330171.92204897f3d"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153138
