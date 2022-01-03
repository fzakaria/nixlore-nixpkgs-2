From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.mkShell: NIX_ENFORCE_PURITY is set during shellHook, but not afterwards
Date: Mon, 03 Jan 2022 05:51:16 +0000
Message-ID: <153298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153298
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`$NIX_ENFORCE_PURITY` is set during invocation of shellHook, but when running commands in the resulting shell - `$NIX_ENFORCE_PURITY` is no longer set. This means that a gcc/ld command that works inside the shell might fail inside the shellHook when moving it here instead of typing it manually (https://github.com/NixOS/nixpkgs/issues/24660). This led to a lot of confusion for me.

### Steps To Reproduce
```nix
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  shellHook = ''
    echo "NIX_ENFORCE_PURITY=$NIX_ENFORCE_PURITY"
  '';
}
```
https://user-images.githubusercontent.com/410028/147901948-b96c4930-d196-4eb8-bdc1-6286b13cbede.png

### Expected behavior
The same environment variables are set both when running the shellHook and running commands in the resulting shell.

It probably makes sense for NIX_ENFORCE_PURITY to not be set inside shellHook.

### Additional context
I'm trying to automate the production of python wheels with shared library dependencies shipped inside the wheels. These wheels can't know anything about nix or the nix store to maximize portability. Using nix-shell with shellHook seemed like my best shot for running commands in an impure way, while still being able to take advantage of nixpkgs providing all my build-time dependencies.

I got stuck for an hour or so here in confusion because of this issue.

### Notify maintainers
@zimbatm @roberth @Mic92 @fzakaria @nh2

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[tobias:~/repos/python-env/abc123]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.84-1-MANJARO, Manjaro Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(tobias): `"nixpkgs-22.05pre340506.5c37ad87222, nixpkgs-afdb5675a18-21.11pre293818.afdb5675a18, pkgs-22.05pre339892.7ac6901f5e3, pkgs-afdb5675a18-21.11pre293818.afdb5675a18"`
 - nixpkgs: `/home/tobias/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153298
