From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustPlatform.buildRustPackage-based packages: cargoBuildFlags is not overridable
Date: Sun, 08 Nov 2020 13:03:06 +0000
Message-ID: <103130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103130
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I tried to build i3status-rust with a custom feature and failed. Presumably this is tied to `rustPlatform.buildRustPackage` being weird.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix build --impure --expr 'let nixpkgs = import (builtins.getFlake "nixpkgs") {}; in nixpkgs.i3status-rust.overrideAttrs (old: { cargoBuildFlags = ["--features=notmuch"]; buildInputs = old.buildInputs ++ [nixpkgs.notmuch]; })'`
2. Launch i3status-rust with following added to the [default config](https://raw.githubusercontent.com/greshake/i3status-rust/master/example_config.toml):
   ```
   [[block]]
   block = "notmuch"
   query = "tag:inbox AND tag:unread"
   threshold_warning = 1
   threshold_critical = 10
   maildir = "~/Maildir"
   interval = 30
   ```
3. Receive error: `Error in block 'notmuch': Unknown block!` signifying that the package was in fact built without the feature.
4. Alternatively, observe `nix log` output for the package - around build phase, the cargo command is printed. The build flags injected are absent.

**Expected behavior**
The build flags from overrideAttrs call are passed to Cargo.

**Screenshots**
n/a

**Additional context**
I assume this is present on every package using the function mentioned in the title.

**Notify maintainers**

cc @globin @backuitist @Ma27 as maintainers of i3status-rust

cc @Mic92 as the one who added `cargoBuildFlags` to the function and is showing up in `git blame`

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.2, NixOS, 21.03.20201108.90576ad (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
 - channels(root): `""`
 - channels(vika): `""`
 - nixpkgs: `/nix/store/82mrz2yf5a8zs0b8hhgc8f1b1w4sfkgi-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
 - i3status-rust
 - rustPlatform.buildRustPackage
 - rustPlatform

# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103130
