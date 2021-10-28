From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust dependencies report hash mismatch
Date: Thu, 28 Oct 2021 20:05:33 +0000
Message-ID: <143461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143461
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

My hydra instance started to report hash mismatches in rust packages (agate, ion, nushell, ox, ripgrep) (I'm cross-compiling to aarch64-multiplatform). It appears that the commit f17c3516fb298dc11890a358d25d0b652e7ac300 introduced this. See also the associated PR: https://github.com/NixOS/nixpkgs/pull/143076.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout nixpkgs @ 55495f7428c39117b02619b7eb3b2db1c14c015b
1. `nix-build -A pkgsCross.aarch64-multiplatform.ripgrep` (just building the `.cargoDeps` attribute would be enough)
1. Downloads all deps...
1. Hash mismatch for cargo dependencies.

```
error: hash mismatch in fixed-output derivation '/nix/store/8jmsdpj0pwr2vv8fwgrmji7l8289z743-ripgrep-13.0.0-vendor.tar.gz-aarch64-unknown-linux-gnu.drv':
         specified: sha256-lyclsHoW6ScPHHiNcW8Dv8bMebGUgtXY65Ko3BB8zc0=
            got:    sha256-fxvTpj7kfDqD1MkeuekI4+nGwSeZz2EWLtclsxjxPuc=
```

### Expected behavior

No hash mismatch.

### Additional context

I don't understand why the linked change would cause this.

### Notify maintainers

@lovesegfault Maybe you know why this happens?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.14-xanmod1-cacule, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre-rc1`
 - channels(root): `"nixos-21.11pre323695.9aeeb7574fb, nixpkgs-21.11pre303315.16105403bdd"`
 - channels(rick): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: ripgrep (example)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143461
