From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: overrideCabal does not modify the .env attribute
Date: Sat, 07 Nov 2020 09:13:45 +0000
Message-ID: <103065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103065
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

If I use `overrideCabal` to, for example, add some build time dependency to a package, this change isn't reflected in the `.env` attribute of that package.

**To Reproduce**

In a directory with a `.cabal` file and `default.nix` containing 

```nix
with pkgs;

haskellPackages.developPackage {
  root = ./.;
  modifier = drv: haskell.lib.addBuildTools drv [ hello ];
}
```

run `nix-shell` and observe that `hello` isn't in `PATH`

**Expected behavior**

In this case I would expect `hello` to be in `PATH`. 

For anyone else bumping into this, for the case of adding build dependencies one can do something like this:

```nix
haskellPackages.developPackage {
  root = ./.;
  modifier = let
    withTools = drv:
      drv.overrideAttrs (attrs: {
        buildInputs = with pkgs;
          attrs.buildInputs ++ [ hello ];
      });
  in drv: withTools drv // { env = withTools drv.env; };
}
```

**Notify maintainers**

@peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103065
