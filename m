From: "shaunsingh" <shaunsingh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovide fails to build on `aarch64-darwin`
Date: Thu, 11 Nov 2021 17:36:19 +0000
Message-ID: <145523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145523
X-GitHub-Login: shaunsingh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Neovide fails to build on aarch64-darwin

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p neovide --run neovide`

 >   = note: ld: framework not found Security
       >           clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `skia-bindings` due to previous error
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
       For full logs, run 'nix log /nix/store/ji5zkfwb0h3nyzi16zibvy084mimygfc-neovide-unstable-2021-10-09.drv'.

Full output:
https://pastebin.com/JVBdqrYS

### Expected behavior
It should build as expected

### Additional context
Locally, neovide builds from source on aarch64-darwin just fine

### Notify maintainers

@ck3d

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"aarch64-darwin"`
 - host os: `Darwin 21.1.0, macOS 12.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(shauryasingh): `"darwin"`
 - channels(root): `"nixpkgs-21.11pre327990.4789953e5c1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145523
