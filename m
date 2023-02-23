From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cargo metadata` complains about that `GLIBCXX_3.4.30` was not found
Date: Thu, 23 Feb 2023 17:41:06 +0000
Message-ID: <217880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217880
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In a directory with a `Cargo.toml` running  `cargo metadata` results in an error with this `shell.nix`
```nix
{ pkgs ? import <nixpkgs> { }
}:
with pkgs;

mkShell {
  packages = with pkgs; [
    cargo
    rustc
  ];

  RUST_BACKTRACE = 1;
  RUST_SRC_PATH = "${rustPlatform.rustLibSrc}";
}
```
The error being:
```console
warning: please specify `--format-version` flag explicitly to avoid compatibility problems
error: process didn't exit successfully: `rustc -vV` (exit status: 1)
--- stderr
rustc: /usr/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/yvcnhajqbwcq35vpnsm1waw557dxcn5v-llvm-15.0.7-lib/lib/libLLVM-15.so)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell` on a directory with the `shell.nix` above
2. run `cargo metadata` on the directory with `Cargo.toml`

### Additional context
I initially encountered this "`GLIBCXX_3.4.30` not found" issue after updating my channels, resulting in no longer being able to call `rustc` from a `vscode-fhs` terminal with the `shell.nix` activated plus `rust-analyzer` no longer working. After I realized that this issue was specific to `vscode-fhs` (presumably because of FHS) I performed a `home-manager switch` and `sudo nixos-rebuild switch`... This solved the issue where I was able to run the `rustc` command from inside `vscode-fhs`, however `rust-analyzer` would still not work.

I seems that this was caused by `cargo metadata` exiting with an error, but this time this error was not tied to any FHS. Both running it from inside `vscode-fhs` and `Alacritty` had the same behavior.

### Notify maintainers
@retrry

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12-zen1, NixOS, 23.05 (Stoat), 23.05pre456838.f5dad40450d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(mathiassven): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217880
