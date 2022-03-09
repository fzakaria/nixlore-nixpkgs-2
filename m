From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.types.package: only call toDerivation when necessary
Date: Wed, 09 Mar 2022 12:34:13 +0000
Message-ID: <163443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163443
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to add flake inputs to `system.extraDependencies` to work around https://github.com/NixOS/nix/issues/3995:

```nix
{ inputs, ... }: {
  system.extraDependencies = [ inputs.foo ];
}
```

but got `error: 'builtins.storePath' is not allowed in pure evaluation mode`.

This is because the current logic for `types.package` assumes that everything that isn't a derivation is a store path and calls `toDerivation` on it, which uses `storePath`. In this case `inputs.foo` is neither a derivation nor a store path, and `toDerivation` is not needed.

Additional question: wouldn't `toDerivation = builtins.storePath` be enough? Why do we need a fake derivation?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163443
base-commit: 8a56a49cc7022f522ae31cbd6a7191aa6f396a8a
