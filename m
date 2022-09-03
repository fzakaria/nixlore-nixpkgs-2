From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install packages in user environment anymore on NixOS (22.05) `error: this derivation has bad 'meta.outputsToInstall' `
Date: Sat, 03 Sep 2022 07:10:52 +0000
Message-ID: <189555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189555
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I cannot use `nix-env -iA` anymore, to install packages:
```console
$ nix-env -iA nixos.jq
installing 'jq-1.6'
error: this derivation has bad 'meta.outputsToInstall'
[remy@typhoon:~]$ nix repl '<nixpkgs>'
Welcome to Nix 2.9.1. Type :? for help.

Loading '<nixpkgs>'...
Added 16535 variables.

nix-repl> jq.meta.outputsToInstall
[ "bin" "man" ]

nix-repl>
```
This applies for any package. nix-shell works:
```console
$ nix-shell -p jq
[nix-shell:~]$ jq --version
jq-1.6
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. ???

### Expected behavior
Being able to install packages in my user environment.

### Additional context
I switched back from nixos-22.05 to nixos-unstable a few times in the previous months.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console

[remy@typhoon:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.05 (Quokka), 22.05.2818.b82ccafb541`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-22.05"`
 - channels(remy): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
```console
[remy@typhoon:~]$ cat /etc/nix/nix.conf
# WARNING: this file is generated from the nix.* options in
# your NixOS configuration, typically
# /etc/nixos/configuration.nix.  Do not edit it!
allowed-users = *
auto-optimise-store = false
cores = 0
extra-sandbox-paths =
max-jobs = auto
require-sigs = true
sandbox = true
sandbox-fallback = false
substituters = https://cache.nixos.org/
system-features = nixos-test benchmark big-parallel kvm
trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
trusted-substituters =
trusted-users = remy
experimental-features = nix-command flakes
builders-use-substitutes = true
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189555
