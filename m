From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: memory leak when building: cargo-geiger
Date: Sat, 22 Apr 2023 16:13:03 +0000
Message-ID: <227644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227644
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```console
nix build nixpkgs#cargo-geiger
```
It takes a while to compile, but when finished the memory usage goes really high in the testphase,
during `Running tests/integration_tests.rs (target/x86_64-unknown-linux-gnu/release/deps/integration_tests-93b3a92f54ea3b19)`
in the step `test test_package::case_1 ... ok`.
I have to keyboard interrupt before oom-killer nukes my GUI.
I have 16 GiB of RAM, so low memory shouldn't be the problem.

### Build log

[gist](https://gist.github.com/Quantenzitrone/552012f5d6c8145e82b02ee89c5b88ae)

### Additional context

### Notify maintainers

@06kellyjac
@evanjs

### Metadata
```console
[user@system:~]$ nix-info -m
- system: `"x86_64-linux"`
- host os: `Linux 6.2.9-zen1, NixOS, 23.05 (Stoat), 23.05.20230411.3fb8eed`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.13.3`
- channels(qz): `""`
- channels(root): `""`
- nixpkgs: `not found`
```
I'm on a flake based system, so no channels.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227644
