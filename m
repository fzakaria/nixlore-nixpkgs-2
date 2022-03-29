From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow unfree packages with `nix shell`
Date: Tue, 29 Mar 2022 10:27:14 +0000
Message-ID: <166220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166220
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, it's not possible to use unfree packages with `nix shell`

e.g.

```
nix shell nixpkgs#python3Packages.cupy
```

a current workaround is to use `--impure`, but one can want both unfree and not impure.

### Possible fix

My guess is that the `legacyPackages` is loaded with inherited `system`.

https://github.com/NixOS/nixpkgs/blob/c618329a61cd39c2b1d34bdd6e5d7127b1d14e3a/flake.nix#L43

There is no way to provide an argument to flakes (see https://github.com/NixOS/nix/issues/3843#issuecomment-661710951) and pass it to the instanciation, and most likely won't ever be.

Therefore, a suggestion would be to add

```nix
legacyPackages.withUnfree = forAllSystems (system: import ./. { inherit system; config.allowUnfree = true; });
```

The downside is that we get all packages twice, e.g. in commands such as `nix search`.

### Note

We could think of being able to pass an argument such as `--allow-unfree` to the Nix command, but in my opinion it is too focused on nixpkgs and most likely to be rejected.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166220
