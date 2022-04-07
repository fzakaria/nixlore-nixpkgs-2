From: "elizagamedev" <elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python39Packages.apsw` fails to build
Date: Thu, 07 Apr 2022 02:52:48 +0000
Message-ID: <167626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167626
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building apsw as a dependency of `calibre` (which overrides some attrs, context below), build tests fail.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p calibre

### Expected behavior
Successful build

### Screenshots
N/A

### Additional context
This is how Calibre overrides apsw, not sure if relevant.
```nix
# /pkgs/applications/misc/calibre/default.nix:87
      (apsw.overrideAttrs (oldAttrs: rec {
        setupPyBuildFlags = [ "--enable=load_extension" ];
      }))
```
### Notify maintainers

Wasn't sure who to @ here, picked some recentish names from git blame.
@fabaff
@jonringer

### Metadata
Using nix flakes, if that's relevant.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.29, NixOS, 22.05 (Quokka), 22.05.20220406.b6966d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - channels(eliza): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167626
