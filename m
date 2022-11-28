From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin doesn't support separateDebugInfo (a fact which is also undocumented)
Date: Mon, 28 Nov 2022 00:49:18 +0000
Message-ID: <203380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203380
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`separateDebugInfo` is ignored on macOS, which seems to be undocumented. #22840 looks possibly related based on search.

Here is it being ignored:

https://github.com/nixos/nixpkgs/blob/341e6fd558abde5b4f6609833ff503c8d1e9b379/pkgs/stdenv/generic/make-derivation.nix#L165

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A python3.debug`
2. Attribute not found?!

### Expected behavior
I expect to have the separate debug symbols output available on Darwin.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@matthewbauer perhaps

### Metadata
```console
eden/scm - [main●] » nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - channels(jade): `""`
 - nixpkgs: `/nix/store/y63kal4f9mmdy14mdfp8d24h6hfi4cqp-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203380
