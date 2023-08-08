From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `NIXPKGS_ALLOW_UNFREE` doesn't work with `nix shell`
Date: Tue, 08 Aug 2023 23:18:16 +0000
Message-ID: <248037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248037
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`NIXPKGS_ALLOW_UNFREE` doesn't work with `nix shell`.

### Steps To Reproduce
All of the below doesn't work:
```bash
nix shell nixpkgs#gpu-screen-recorder-gtk

NIXPKGS_ALLOW_UNFREE=1 nix shell nixpkgs#gpu-screen-recorder-gtk

export NIXPKGS_ALLOW_UNFREE=1
nix shell nixpkgs#gpu-screen-recorder-gtk
```

### Expected behavior
The package should install.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.05 (Stoat), 23.05.20230726.f3fbbc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/7gfqnq3bgpyfl8xv80r3wbzqkyv4bwc1-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248037
