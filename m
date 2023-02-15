From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rocksdb: install_name_tool not found when cross compiling on darwin
Date: Wed, 15 Feb 2023 03:59:19 +0000
Message-ID: <216431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216431
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`install_name_tool` is not found when cross compiling rocksdb on x86 darwin to aarch64.

zstd has the same problem on release-22.11 branch, but works on master somehow.
rocksdb don't work on master

### Steps To Reproduce
Steps to reproduce the behavior:
```bash
$ nix-channel --list
nixos https://nixos.org/channels/nixos-22.11
$ nix-build -E "(import <nixos> {}).zstd"
...
/nix/store/s3q5k8wmx71ihcf611fxzbnkkpyrh4dk-zstd-1.5.2-bin
$ nix-build -E "(import <nixos> {}).pkgsCross.aarch64-darwin.zstd"
/nix/store/m4izhmdblbb7l4bi1dd8wkx19bahwjm1-zstd-aarch64-apple-darwin-1.5.2-bin
$ nix-build -E "(import <nixpkgs> {}).pkgsCross.aarch64-darwin.rocksdb"
...
/nix/store/xflfnpjmc2ib9npzb3wf1cv17mvpzmx7-stdenv-darwin/setup: line 102: install_name_tool: command not found
```
### Expected behavior
cross compiling on darwin should work

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(yihuang): `"nixos-22.11, nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/yihuang/.nix-defexpr/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216431
