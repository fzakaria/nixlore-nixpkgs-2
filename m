From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Puddletag fails to run
Date: Thu, 26 Jan 2023 09:17:47 +0000
Message-ID: <212738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212738
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Recently, we fixed `puddletag`: https://github.com/NixOS/nixpkgs/pull/201599. However, on `nixpkgs-unstable`, `puddletag` still fails to run on my machine throughing the dreaded:

```
puddletag Version: 2.2.0
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix run nixpkgs#puddletag

### Additional context
The application seems to be correctly wrapped:

```
! /nix/store/pj1hnyxhcsw1krmhnbb9rjvqssbzliw8-bash-5.2-p15/bin/bash -e
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/41yj61kv18cpx7rh4gbrzankxb0r1xd2-python3.10-PyQt5-5.15.7/bin'':'/':'}
PATH='/nix/store/41yj61kv18cpx7rh4gbrzankxb0r1xd2-python3.10-PyQt5-5.15.7/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
```
but still, it does not work.

### Notify maintainers
@peterhoeg and myself.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89, NixOS, 23.05 (Stoat), 23.05.20230124.e10dc5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.1`
 - nixpkgs: `/nix/store/6m80n2j1kc4px881n75sp3yx6gblsc56-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212738
