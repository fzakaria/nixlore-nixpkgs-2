From: "duckpuppy" <duckpuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blackbox 2.0.0 fails to build
Date: Tue, 17 Aug 2021 13:56:02 +0000
Message-ID: <134445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134445
X-GitHub-Login: duckpuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
blackbox-2.0.0 fails to build with test failures.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env -i blackbox

### Expected behavior
blackbox builds

### Screenshots
```
  make copy-uninstall     Remove blackbox files from /nix/store/905xlz3bx4j1yycbd8fj7f617av1p0la-blackbox-2.0.0/bin/
  make test               Run tests
running tests
check flags: SHELL=/nix/store/715y5lnw12vdcc3hh9sc9vbkdi6c83x6-bash-4.4-p23/bin/bash VERBOSE=y test
/nix/store/715y5lnw12vdcc3hh9sc9vbkdi6c83x6-bash-4.4-p23/bin/bash: pkill: command not found
tools/auto_system_test: line 7: spawn: command not found
tools/auto_system_test: line 25: syntax error near unexpected token `}'
tools/auto_system_test: line 25: `}'
make: *** [Makefile:145: confidence] Error 2
builder for '/nix/store/ik7dqwnsrx3p59x94cdngbmsqwajc7gx-blackbox-2.0.0.drv' failed with exit code 2
```

### Notify maintainers
@ericsagnes 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(paikens): `"home-manager, nixos-21.05.2501.94c989365d5, nixpkgs-21.11pre309233.70dc433f2eb, nixpkgs-master, nur-duckpuppy, nur-gerschtli, unstable-21.11pre309163.23485f23ff8, nixpkgs-unstable-21.11pre299378.db6e089456c, darwin"`
 - nixpkgs: `/nix/store/jygrjgj2q8qbnhza762pfxwqiqgm1yla-nixpkgs-unstable.tar.gz`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134445
