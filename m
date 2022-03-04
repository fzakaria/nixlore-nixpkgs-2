From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to update system with home-manager and `podman`
Date: Fri, 04 Mar 2022 01:41:09 +0000
Message-ID: <162694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162694
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

With `podman` installed to `home.packages`, running `home-manager switch` results in:

```
building '/nix/store/8rir90i2sgmyyqcsazm8vmac5wxgrp52-home-manager-path.drv'...
error: not a directory: `/nix/store/yyqyc86np5bisl5a1g25wvdvvamrxc1v-podman-wrapper-4.0.2/etc'
builder for '/nix/store/8rir90i2sgmyyqcsazm8vmac5wxgrp52-home-manager-path.drv' failed with exit code 2
```

### Steps To Reproduce

1. Add `podman` to `home.packages`
2. `home-manager switch`

### Expected behavior

Switch continues without error.

### Additional context

Strangely, building in `nixpkgs` seems to work fine: `nix-build -A podman`. If I pin podman to 4ee1f9eafc15a291bbb838f80a47bf2f4c97ce80 there is no problem. So it seems related to https://github.com/NixOS/nixpkgs/pull/161130.

### Notify maintainers

@marsam @zowoq 

### Metadata

```yaml
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(abutler): `"home-manager, nixpkgs-22.05pre358575.ad267cc9cf3"`
 - nixpkgs: `/Users/abutler/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162694
