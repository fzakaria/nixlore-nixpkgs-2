From: "samarthkishor" <samarthkishor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scryer-prolog fails to build on Linux (non-NixOS)
Date: Thu, 09 Sep 2021 02:04:11 +0000
Message-ID: <137149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137149
X-GitHub-Login: samarthkishor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
scryer-prolog (0.8.127) fails to build on Linux (Elementary OS, x86_64)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs/nixpkgs-unstable#scryer-prolog`

### Expected behavior
I expected the scryer-prolog package to install successfully.

### Screenshots

### Additional context
Error from log:
```
[...]
   Compiling dirs v2.0.2
error[E0308]: mismatched types
   --> /build/scryer-prolog-0.8.127-vendor.tar.gz/lexical-core/src/atof/algorithm/bigcomp.rs:243:55
    |
243 |     let nlz = den.leading_zeros().wrapping_sub(wlz) & (u32::BITS - 1);
    |                                                       ^^^^^^^^^^^^^^^ expected `usize`, found `u32`

error[E0277]: no implementation for `usize & u32`
   --> /build/scryer-prolog-0.8.127-vendor.tar.gz/lexical-core/src/atof/algorithm/bigcomp.rs:243:53
    |
243 |     let nlz = den.leading_zeros().wrapping_sub(wlz) & (u32::BITS - 1);
    |                                                     ^ no implementation for `usize & u32`
    |
    = help: the trait `BitAnd<u32>` is not implemented for `usize`
[...]
```
### Notify maintainers

@malbarbo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0-27-generic, elementary OS, 6 Odin`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(samarth): `"nixpkgs-21.11pre308173.10bb0364861"`
 - nixpkgs: `/home/samarth/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137149
