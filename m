From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spamassassin
Date: Wed, 12 Jul 2023 18:49:05 +0000
Message-ID: <243129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243129
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `spamassassin` at f2406198ea0e4e37d4380d0e20336c575b8f8ef9 (nixos-unstable at the time of writing)

### Build log

https://hydra.nixos.org/build/227386996

### Additional context

Add any other context about the problem here.

Git bisect seems to suggest that the recent bump for poppler is the cause:

```
# bad: [f2406198ea0e4e37d4380d0e20336c575b8f8ef9] Merge pull request #242861 from r-ryantm/auto-update/ani-cli
# good: [4a729ce4b1fe5ec4fffc71c67c96aa5184ebb462] Merge pull request #242323 from hercules-ci/add-labeler-module-system
git bisect start 'f2406198ea0e4e37d4380d0e20336c575b8f8ef9' '4a729ce4b1fe5ec4fffc71c67c96aa5184ebb462'
# good: [e7c90c1dcbe49094e0cb148dcb108c75647644c2] Merge pull request #242670 from jmbaur/update-xilinx-bootgen
git bisect good e7c90c1dcbe49094e0cb148dcb108c75647644c2
# bad: [170b6714ad98897c95ba26b58e1e693e1274a903] poppler: 23.02.0 → 23.07.0
git bisect bad 170b6714ad98897c95ba26b58e1e693e1274a903
# good: [5a01208e9ee2e467e11cc509873c2a49c315e658] Merge pull request #242542 from blaggacao/init-python-annotated-types
git bisect good 5a01208e9ee2e467e11cc509873c2a49c315e658
# good: [2aa2a03767ae0536149fd9b8d1299407f4aaaa3a] Merge pull request #242815 from r-ryantm/auto-update/gotrue-supabase
git bisect good 2aa2a03767ae0536149fd9b8d1299407f4aaaa3a
# good: [b9cdb7a6ced9eb0c91fbec595aed8e24d83b0468] Merge pull request #237365 from msfjarvis/hs/fix-fzf-tmux
git bisect good b9cdb7a6ced9eb0c91fbec595aed8e24d83b0468
# good: [70c518a59332fee4e2dd340180806625e9f7ed11] Merge pull request #242738 from r-ryantm/auto-update/python310Packages.mlflow
git bisect good 70c518a59332fee4e2dd340180806625e9f7ed11
# good: [d7ef505ab0c07a8c627485ff97f14f93c5d2987e] Merge pull request #242767 from r-ryantm/auto-update/ryujinx
git bisect good d7ef505ab0c07a8c627485ff97f14f93c5d2987e
# good: [e2078e747c791cf839664d584628f5f2ee89a32a] Merge pull request #242775 from r-ryantm/auto-update/cbmc
git bisect good e2078e747c791cf839664d584628f5f2ee89a32a
# first bad commit: [170b6714ad98897c95ba26b58e1e693e1274a903] poppler: 23.02.0 → 23.07.0
```

### Notify maintainers

@qknight @alyssais

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.1-zen1, NixOS, 23.11 (Tapir), 23.11.20230710.4a729ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(scrumplex): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/nix/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243129
