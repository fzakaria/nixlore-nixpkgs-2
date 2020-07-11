From: "timothee-haudebourg" <timothee-haudebourg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nightly rustc needs `libz.so.1` to run
Date: Sat, 11 Jul 2020 17:19:40 +0000
Message-ID: <92946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92946
X-GitHub-Login: timothee-haudebourg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When installed with rustup, the Rust nightly compiler crashes with:
```
$HOME/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/bin/rustc: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```

### Steps to reproduce

- Install `rustup`
- Run `rustup install nightly`
- Run `$HOME/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/bin/rustc`

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.116, NixOS, 19.09.2520.289466dd6a1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(timothee): `"nixpkgs-20.09pre233919.aba048f0bf2"`
 - channels(root): `"nixos-19.09.2520.289466dd6a1"`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92946
