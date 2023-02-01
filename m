From: "pelme" <pelme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python fails to build with enableOptimizations = true on aarch64-darwin
Date: Wed, 01 Feb 2023 20:19:25 +0000
Message-ID: <214040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214040
X-GitHub-Login: pelme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -E 'with import <nixpkgs> { }; python311.override { enableOptimizations = true; }'`

### Build log
https://gist.github.com/pelme/212a67e6b6e09fc93a7cd4664e67db53

### Additional context
It builds and works as expected on `x86_64-linux` and `x86_64-darwin`.

### Metadata
```console
~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214040
