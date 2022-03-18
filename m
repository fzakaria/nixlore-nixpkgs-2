From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: magic-wormhole-transit-relay: Cannot get environment
Date: Fri, 18 Mar 2022 21:17:48 +0000
Message-ID: <164775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164775
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nix-build -E "with (import <nixpkgs> {}); python3.withPackages (pypkgs: with pypkgs; [magic-wormhole-transit-relay])"`
```
these derivations will be built:
  /nix/store/igya112v7n181600l9va1kin9rp1i9mh-python3-3.9.6-env.drv
building '/nix/store/igya112v7n181600l9va1kin9rp1i9mh-python3-3.9.6-env.drv'...
error: collision between `/nix/store/bm9ravdndw17dzdy963a164sgnhwzqy4-python3.9-Twisted-21.7.0/lib/python3.9/site-packages/twisted/plugins/dropin.cache' and `/nix/store/s68magn0jnr2w3dhzc48sv89inp9k9wg-python3.9-magic-wormhole-transit-relay-0.2.1/lib/python3.9/site-packages/twisted/plugins/dropin.cache'
builder for '/nix/store/igya112v7n181600l9va1kin9rp1i9mh-python3-3.9.6-env.drv' failed with exit code 25
error: build of '/nix/store/igya112v7n181600l9va1kin9rp1i9mh-python3-3.9.6-env.drv' failed
```
### Expected behavior
It builds

### Notify maintainers

@dotlambda as the packager

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.28-1-lts, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels: `"nixpkgs-21.11.335820.521e4d7d13b, nixpkgs-unstable-22.05pre352357.98bb5b77c8c"`
 - nixpkgs: `~/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164775
