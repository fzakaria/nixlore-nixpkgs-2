From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildCargoPackage fails when a dependency uses `[workspace.dependencies]`
Date: Fri, 25 Nov 2022 02:18:02 +0000
Message-ID: <202762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202762
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When a rust crate [uses workspace.dependencies](https://github.com/YoloDev/hass-rs/blob/0014313a19be1160da2a7d180a567edae7e72cfb/Cargo.toml#L10) and a nix package attempts to depend on it, building fails:

```
++ env CC_x86_64-unknown-linux-gnu=/nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0/bin/c++ cargo build -j 32 --target x86_64-unknown-linux-gnu --frozen --release
failed to get `hass-mqtt-discovery` as a dependency of package `test v0.0.0 (/build/source)`

Caused by:
  failed to load source for dependency `hass-mqtt-discovery`

Caused by:
  Unable to update https://github.com/YoloDev/hass-rs?branch=poc/builder#0014313a

Caused by:
  failed to update replaced source https://github.com/YoloDev/hass-rs?branch=poc/builder#0014313a

Caused by:
  failed to parse manifest at `/build/cargo-vendor-dir/hass-mqtt-discovery-macros-0.0.0/Cargo.toml`

Caused by:
  failed to find a workspace root

```

### Steps To Reproduce

Try building a [test package that depends on such a crate](https://github.com/arcnmx/hass-rs/blob/nixpkgs-repro/flake.nix):

```bash
nix build -L github:arcnmx/hass-rs/nixpkgs-repro#
```

### Expected behavior
It should build!

### Additional context

[Removing the workspace.dependencies](https://github.com/arcnmx/hass-rs/commit/c0dff6de4f0b509a05ae6e585d123c7c2e495c8c) (and updating the package to use it) allows the build to work normally.

This issue presumably interacts with cargo vendor and `importCargoLock` in some way, but I'm not really sure what's at fault here?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
:; nix run nixpkgs#nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.11.0, nixpkgs: /home/arc/.config/nix/path/nixpkgs)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202762
