From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lief` python package cannot be imported
Date: Mon, 02 Jan 2023 17:32:48 +0000
Message-ID: <208779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208779
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `lief` python package cannot be imported with `withPackages`. The package's files don't appear to be copied / symlinked into the generated Python environment.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -E 'with import <nixpkgs> {}; pkgs.python3.withPackages (p: [p.lief])' --command python3`
2. `import lief`
3. `ModuleNotFoundError: No module named 'lief'`

### Expected behavior

Since this is registered as a Python package, I expect it to be importable with `withPackages`.

### Notify maintainers

CC @Lassulus

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.1, NixOS, 23.05 (Stoat), 23.05.20221229.677ed08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos, nixpkgs"`
 - channels(ath): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208779
