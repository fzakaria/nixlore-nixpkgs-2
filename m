From: "Brawl345" <Brawl345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: poetry
Date: Sat, 08 Jul 2023 15:53:08 +0000
Message-ID: <242299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242299
X-GitHub-Login: Brawl345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *poetry* (e.g. `nix run nixpkgs#poetry`)
2. Fails

### Build log
```
error: builder for '/nix/store/2pzyddfrdv1ycqplxigg5i500g8dh21x-python3.10-poetry-1.4.2.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: installer<0.8.0,>=0.7.0 in /nix/store/4v4kq5dsp1prqz1pqh03m27kc4ayvx2g-python3.10-installer-0.7.0/lib/python3.10/site-packages (from poetry==1.4.2) (0.7.0)
       > Requirement already satisfied: poetry-plugin-export<2.0.0,>=1.3.0 in /nix/store/mwf9y7by5vs7vip2sy9rsabnacj24r8i-python3.10-poetry-plugin-export-1.3.1/lib/python3.10/site-packages (from poetry==1.4.2) (1.3.1)
       > Requirement already satisfied: pyproject-hooks<2.0.0,>=1.0.0 in /nix/store/zal7vb9xi8bmb78yb6j5pvqf8fzyc8xp-python3.10-pyproject-hooks-1.0.0/lib/python3.10/site-packages (from poetry==1.4.2) (1.0.0)
       > Requirement already satisfied: virtualenv!=20.4.5,!=20.4.6,<21.0.0,>=20.4.3 in /nix/store/5cznfp52kaq8lmf0678nxrzpwxgn25p2-python3.10-virtualenv-20.19.0/lib/python3.10/site-packages (from poetry==1.4.2) (20.19.0)
       > Requirement already satisfied: pkginfo<2.0.0,>=1.9.4 in /nix/store/691yhhxpqjm263d7nnb2nlhrn2xpddwm-python3.10-pkginfo-1.9.6/lib/python3.10/site-packages (from poetry==1.4.2) (1.9.6)
       > Requirement already satisfied: poetry-core==1.5.2 in /nix/store/wgvwqr3byk0iiiyavdxp1qfzbz7gxafg-python3.10-poetry-core-1.5.2/lib/python3.10/site-packages (from poetry==1.4.2) (1.5.2)
       > Requirement already satisfied: jsonschema<5.0.0,>=4.10.0 in /nix/store/haczzx7ybk5ikmz2vhfcb62lq0h72876-python3.10-jsonschema-4.17.3/lib/python3.10/site-packages (from poetry==1.4.2) (4.17.3)
       > ERROR: Could not find a version that satisfies the requirement cachecontrol[filecache]<0.13.0,>=0.12.9 (from poetry) (from versions: none)
       > ERROR: No matching distribution found for cachecontrol[filecache]<0.13.0,>=0.12.9
       > 
       For full logs, run 'nix log /nix/store/2pzyddfrdv1ycqplxigg5i500g8dh21x-python3.10-poetry-1.4.2.drv'.
```
### Additional context

Tested on darwin and NixOS, both on **ARM64**. Using nixpkgs-unstable.

### Notify maintainers

@jakewaksbaum or @dotlambda

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/426grpcknijk419cffsznb8bs28d7l3w-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242299
