From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rustracer` fails to build on unstable
Date: Sun, 11 Apr 2021 15:17:00 +0000
Message-ID: <119155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119155
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The rustracer package does not build on unstable.

**To Reproduce**
Steps to reproduce the behavior:
1. Try to install rust-racer from unstable; for example, `nix-env -i rustracer` when unstable is set as the default channel

**Expected behavior**
A substitute pulled from the build server, or successfully built locally if no substitute is available

**Screenshots**
Full output is attached. Relevant errors:
```
error[E0557]: feature has been removed
  --> /build/racer-2.1.40-vendor.tar.gz/rustc-ap-rustc_data_structures/src/lib.rs:18:12
   |
18 | #![feature(optin_builtin_traits)]
   |            ^^^^^^^^^^^^^^^^^^^^ feature has been removed
   |
   = note: renamed to `auto_traits`

error[E0658]: auto traits are experimental and possibly buggy
  --> /build/racer-2.1.40-vendor.tar.gz/rustc-ap-rustc_data_structures/src/sync.rs:30:9
   |
30 |         pub auto trait Send {}
   |         ^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: see issue #13231 <https://github.com/rust-lang/rust/issues/13231> for more information
   = help: add `#![feature(auto_traits)]` to the crate attributes to enable

error[E0658]: auto traits are experimental and possibly buggy
  --> /build/racer-2.1.40-vendor.tar.gz/rustc-ap-rustc_data_structures/src/sync.rs:31:9
   |
31 |         pub auto trait Sync {}
   |         ^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: see issue #13231 <https://github.com/rust-lang/rust/issues/13231> for more information
   = help: add `#![feature(auto_traits)]` to the crate attributes to enable

error: aborting due to 3 previous errors
```
**Additional context**
In my setup, the nix package manager is running on an Arch installation.

**Notify maintainers**
@jagajaga @ma27

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-21.05pre281594.6fc2b7ecc2a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rustracer
[rustracer-build-attempt.txt](https://github.com/NixOS/nixpkgs/files/6292103/rustracer-build-attempt.txt)

# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119155
