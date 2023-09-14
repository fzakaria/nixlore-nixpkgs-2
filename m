From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: katana
Date: Thu, 14 Sep 2023 01:34:08 +0000
Message-ID: <255050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255050
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build nixpkgs#katana`
2. observe that build exited with success code, but `result` directory is empty.

### Build log
```
katana> unpacking sources
katana> unpacking source archive /nix/store/rdivf3r4i8xigkbn3yvr4mjsqk5phmfa-source
katana> source root is source
katana> patching sources
katana> updateAutotoolsGnuConfigScriptsPhase
katana> configuring
katana> building
katana> Building subPackage ./cmd/katana
katana> package github.com/projectdiscovery/katana/cmd/katana
katana>         imports github.com/projectdiscovery/katana/internal/runner
katana>         imports github.com/projectdiscovery/katana/pkg/engine/hybrid
katana>         imports github.com/projectdiscovery/katana/pkg/engine/common
katana>         imports github.com/projectdiscovery/katana/pkg/engine/parser
katana>         imports github.com/projectdiscovery/katana/pkg/utils
katana>         imports github.com/BishopFox/jsluice
katana>         imports github.com/smacker/go-tree-sitter/javascript: build constraints exclude all Go files in /build/source/vendor/github.com/smacker/go-tree-sitter/javascript
katana> running tests
katana> package github.com/projectdiscovery/katana/cmd/katana
katana>         imports github.com/projectdiscovery/katana/internal/runner
katana>         imports github.com/projectdiscovery/katana/pkg/engine/hybrid
katana>         imports github.com/projectdiscovery/katana/pkg/engine/common
katana>         imports github.com/projectdiscovery/katana/pkg/engine/parser
katana>         imports github.com/projectdiscovery/katana/pkg/utils
katana>         imports github.com/BishopFox/jsluice
katana>         imports github.com/smacker/go-tree-sitter/javascript: build constraints exclude all Go files in /build/source/vendor/github.com/smacker/go-tree-sitter/javascript
katana> installing
katana> post-installation fixup
katana> shrinking RPATHs of ELF executables and libraries in /nix/store/4767aldkqi90586wahb3i2v508dz3379-katana-1.0.3
katana> checking for references to /build/ in /nix/store/4767aldkqi90586wahb3i2v508dz3379-katana-1.0.3...
katana> patching script interpreter paths in /nix/store/4767aldkqi90586wahb3i2v508dz3379-katana-1.0.3
```
### Additional context

Removing the following [line](https://github.com/NixOS/nixpkgs/blob/a7c9c812e0c4d544cebf4566158560220346c9b2/pkgs/tools/security/katana/default.nix#L19) fixes the issue for me.
```diff
-  CGO_ENABLED = 0;
```
Disclaimer: I'm not familiar with golang so I'm not sure what this does or why it was added in the first place.

### Notify maintainers

@dit7ya

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.11 (Tapir), 23.11.20230908.db9208a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager, nixos, nixos-unstable"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255050
