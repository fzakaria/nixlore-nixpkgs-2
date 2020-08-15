From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.hocker marked as broken
Date: Sat, 15 Aug 2020 18:30:29 +0000
Message-ID: <95517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95517
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
error: Package ‘hocker-1.0.5’ in /path/to/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:127808 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

This currently breaks the `fetchdocker` tooling, which breaks the `nixosTests.hocker-fetchdocker`, which is a problem for https://github.com/NixOS/nixpkgs/issues/72828

We should either try to fix hocker, or migrate fetchdocker to something like skopeo if possible.

cc @maralorn

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95517
