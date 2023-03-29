From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pdm
Date: Wed, 29 Mar 2023 06:04:30 +0000
Message-ID: <223698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223698
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *pdm*

### Build log
```
error: builder for '/nix/store/p464nb689l73alkl4i2lh3515yfzynr8-pdm-2.4.6.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: resolvelib<0.10,>=0.9 in /nix/store/dwb5s5v7sg1k1sv0mgldpg3bapd8z0xf-python3.10-resolvelib-0.9.0/lib/python3.10/site-packages (from pdm==2.4.6) (0.9.0)
       > Requirement already satisfied: packaging!=22.0,>=20.9 in /nix/store/bpv09mnzvqk9zzm9314h3z4hi27xv9wl-python3.10-packaging-23.0/lib/python3.10/site-packages (from pdm==2.4.6) (23.0)
       > Requirement already satisfied: findpython>=0.2.2 in /nix/store/p89x5gwskbrxpacfi6ayd4khm0wimmh6-python3.10-findpython-0.2.4/lib/python3.10/site-packages (from pdm==2.4.6) (0.2.4)
       > Requirement already satisfied: pyproject-hooks in /nix/store/sspwkihl8ndvcdgac1xqk96gnqrqzad4-python3.10-pyproject-hooks-1.0.0/lib/python3.10/site-packages (from pdm==2.4.6) (1.0.0)
       > Requirement already satisfied: platformdirs in /nix/store/yraa6hj8b646gm3gf26xmzk97099ifas-python3.10-platformdirs-3.0.0/lib/python3.10/site-packages (from pdm==2.4.6) (3.0.0)
       > Requirement already satisfied: tomli>=1.1.0 in /nix/store/im1pj5bhf83apz9vfqzjwf8w87x7jszj-python3.10-tomli-2.0.1/lib/python3.10/site-packages (from pdm==2.4.6) (2.0.1)
       > Requirement already satisfied: requests-toolbelt in /nix/store/gw0hb9ak7bjcsp4d777m9rnji6fchc9f-python3.10-requests-toolbelt-0.10.1/lib/python3.10/site-packages (from pdm==2.4.6) (0.10.1)
       > ERROR: Could not find a version that satisfies the requirement installer<0.7,>=0.6 (from pdm) (from versions: none)
       > ERROR: No matching distribution found for installer<0.7,>=0.6
       >
       For full logs, run 'nix log /nix/store/p464nb689l73alkl4i2lh3515yfzynr8-pdm-2.4.6.drv'.
error: 1 dependencies of derivation '/nix/store/iwqzbgab22c1m5h45hnlxgg3y2sf8vlj-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mlfs1jajnb1kxsix8wr6wx0dkwm4gv7k-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pcb1d7fal3dcqf7vdqsr9415imxgqln3-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a2c48rzmrjxw7q65lnc725jnh25r41lb-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v62qm6fjp7g4sk2is0fjjag6qw4p8zvl-pdm-2.4.6-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y4j3zd7j1wdr24ipb8ni0rzhr1m0ai72-home-manager-generation.drv' failed to build
```
### Additional context

flake nixpkgs:
```
    "nixpkgs": {
      "locked": {
        "lastModified": 1679944645,
        "narHash": "sha256-e5Qyoe11UZjVfgRfwNoSU57ZeKuEmjYb77B9IVW7L/M=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "4bb072f0a8b267613c127684e099a70e1f6ff106",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
### Notify maintainers

@cpcloud

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/qr9awx73k8wv6y6j8sl0w3gkd3c8xv09-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223698
