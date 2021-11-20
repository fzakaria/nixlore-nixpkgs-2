From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Move systemd-lib.nix and systemd-unit-options.nix into utils
Date: Sat, 20 Nov 2021 22:56:52 +0000
Message-ID: <146815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146815
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several modules that redundantly import the `systemd-lib.nix` and `systemd-unit-options.nix` files. I thought it'd be good if they all got them from the same place.

Tested with:

```
nix-build nixos/tests/systemd-*.nix nixos/tests/restic.nix
```

All test results were fetched from cache, so eval is unchanged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146815
base-commit: 09b01aa435a5214376d71a787717c07bed60ed4c
