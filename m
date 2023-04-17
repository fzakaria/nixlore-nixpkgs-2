From: "nalves599" <nalves599@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: invalid path to rust-analyzer-build-deps
Date: Mon, 17 Apr 2023 13:45:32 +0000
Message-ID: <226647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226647
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While running the `pkgs/development/node-packages/generate.sh` I got the following error:
```
fetching local directory: ../../applications/editors/vscode/extensions/rust-analyzer/build-deps from .
Error: ENOENT: no such file or directory, open '/home/nalves599/Documents/NixPkgs/master/pkgs/applications/editors/vscode/extensions/rust-analyzer/build-deps/package.json
```
This happens when it tries to build the `rust-analyzer-build-deps` node package because the path have changed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `./pkgs/development/node-packages/generate.sh`

### Expected behavior
Be able to update node-packages list.

### Additional context
Refactor of vscode extensions which made the path change (#221878). 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.104, NixOS, 22.11 (Raccoon), 22.11.20230325.da26ae9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(nalves599): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226647
