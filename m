From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mipsel-linux stdenv does not evaluate from flake
Date: Mon, 10 Jan 2022 11:51:14 +0000
Message-ID: <154277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154277
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The flake output `legacyPackages.mipsel-linux.stdenv` does not eval. It would be preferable if it did, because then flakes could map over all the outputs of the Nixpkgs flake, like this:
```
{ self, nixpkgs }: {
  overlay = final: prev: { };
  legacyPackages = nixpkgs.lib.attrsets.mapAttrs
    (sys: pkgs: pkgs.extend self.overlay)
    nixpkgs.legacyPackages;
}
```

Error message is `error: attribute 'busybox' missing` from [pkgs/stdenv/linux/bootstrap-tools/default.nix:6](https://github.com/NixOS/nixpkgs/blob/b426ea250c498a995d97b03907fde9ef592e6b9f/pkgs/stdenv/linux/bootstrap-tools/default.nix#L6).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#legacyPackages.mipsel-linux.stdenv`

### Expected behavior
A cleaner error, a broken package, or no `mipsel` in `flake.nix`.

### Notify maintainers

@viric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154277
