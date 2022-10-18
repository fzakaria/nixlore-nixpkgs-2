From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `imports` preprocessing function
Date: Tue, 18 Oct 2022 12:29:26 +0000
Message-ID: <196584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196584
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Modules have many different applications nowadays: NixOS, home-manager, nix-darwin, NixOS tests, (soon) NixOps networks, Arion, and the list goes on.
Each of these benefit from a standardized flake attribute, but this leads to a bit of boilerplate:

```nix
{
  imports = [
    foo.nixosModules.default
    bar.nixosModules.default
    baz.nixosModules.default
    qux.nixosModules.quxExperimental
  ];
}
```

This could be automated with an `evalModules` parameter.

```nix
{
  evalModules = {
    #...

    # A function that preprocess the raw `imports`.
    # This can be used to pick out the default module in flake.
    # The argument can be of any type. The return value must
    # be a valid imports item. It should not ignore any imports,
    # so that imports preparation is a convenience, not a liability.
    prepareImport ? x: x
  }:
  #...
```

##### NixOS

```nix
evalModules {
  inherit modules;
  prepareImport = x:
    if x?nixosModules.default && x?inputs && x.sourceInfo
    then x.nixosModules.default
    else x;
}
```

Afterwards: no more wall of text. Non-default modules grab more attention, but may require more knowledge to write if no example is around.

```nix
{
  imports = [
    foo
    bar
    baz
    qux.nixosModules.quxExperimental
  ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196584
