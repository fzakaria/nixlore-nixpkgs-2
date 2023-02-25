From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs does not have i686-linux bootstrap binaries for musl libc
Date: Sat, 25 Feb 2023 10:09:28 +0000
Message-ID: <218201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218201
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I get this error when the packages i build contain any musl one. Blocking me from reviewing PRs.

> error: evaluation aborted with the following error message: 'unsupported platform for the pure Linux stdenv'
>
>  … while evaluating the attribute 'builder' of the derivation 'bootstrap-tools'

Full error: https://gist.github.com/davidak/e91d0eb63c002ca0afcc5d2d75fa8432

Issue for a more helpful error message: https://github.com/NixOS/nixpkgs/issues/239351

### Steps To Reproduce
Steps to reproduce the behavior:

`nix eval -f '<nixpkgs>' pkgsMusl.hello --argstr system i686-linux --show-trace`

### Expected behavior
No error.

### Additional context

I think the solution would be to disable musl libc on i686-linux until it actually works. So Nix or nixpkgs-review don't even try to build it.

### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 22.11 (Raccoon), 22.11.2630.e6d5772f351`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218201
