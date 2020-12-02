From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: allow to be built on remote builder
Date: Wed, 02 Dec 2020 19:14:15 +0000
Message-ID: <105675.c737438511@nixpkgs.nixlore.dev>
In-Reply-To: <105675@nixpkgs.nixlore.dev>
References: <105675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105675#issuecomment-737438511
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This my nix config:

```
# WARNING: this file is generated from the nix.* options in
# your NixOS configuration, typically
# /etc/nixos/configuration.nix.  Do not edit it!
build-users-group = nixbld
max-jobs = auto
cores = 0
sandbox = true



substituters = https://nix-community.cachix.org https://mic92.cachix.org https://cache.nixos.org/
trusted-substituters = 
trusted-public-keys = nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs= mic92.cachix.org-1:gi8IhgiT3CYZnJsaW7fxznzTkMUOn1RY4GmXdT/nXYQ= cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
auto-optimise-store = false
require-sigs = true
trusted-users = nix joerg root
allowed-users = *

system-features = nixos-test benchmark big-parallel kvm
sandbox-fallback = false

builders-use-substitutes = true
keep-outputs = true
keep-derivations = true
# in zfs we trust
fsync-metadata = false
experimental-features = nix-command flakes

flake-registry = /nix/store/phbpq3yxyf96kilx3k9yaxlkyjwcqr01-source/flake-registry.json
```

```
# /etc/nix/machines
nix@martha.r x86_64-linux /run/secrets/id_buildfarm 8 1 big-parallel,kvm,nixos-test 
nix@donna.r x86_64-linux /run/secrets/id_buildfarm 8 1 big-parallel,kvm,nixos-test 
nix@amy.r x86_64-linux /run/secrets/id_buildfarm 8 1 big-parallel,kvm,nixos-test 
nix@clara.r x86_64-linux /run/secrets/id_buildfarm 8 1 big-parallel,kvm,nixos-test 
nix@rose.r x86_64-linux /run/secrets/id_buildfarm 8 1 big-parallel,kvm,nixos-test 
mic92@prism.r x86_64-linux /root/.ssh/id_ed25519 4 1 big-parallel,kvm,nixos-test 
nix@eve.thalheim.io x86_64-linux /run/secrets/id_buildfarm 4 1 big-parallel,kvm,nixos-test 
mic92@aarch64.nixos.community aarch64-linux /root/.ssh/id_ed25519 96 1 big-parallel,kvm,nixos-test 
```
