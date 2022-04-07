From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `xnu` not building on aarch64-darwin
Date: Thu, 07 Apr 2022 10:52:58 +0000
Message-ID: <167683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167683
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The xnu package, which is a dependency of openconnect via network_cmds, doesn't build on aarch64-darwin (M1 macs).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Clone current master
2. `nix-build -A xnu`
3. See failure

### Expected behavior
Build succeeds

### Additional context

This might be related to #150880.

Failing build: https://hydra.nixos.org/build/172392835
```
clang-11: error: cannot use 'cpp-output' output with multiple -arch options
mig: fatal: "<no name yet>", line -1: no SubSystem declaration
```
### Notify maintainers

@NixOS/darwin-maintainers

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"

- system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(kubukoz): `"nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167683
