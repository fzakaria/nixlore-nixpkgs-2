From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `qt5 now uses makeScopeWithSplicing which does not have "overrideScope'"` warning during `nix search`
Date: Sat, 08 Jul 2023 18:41:15 +0000
Message-ID: <242320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242320
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When doing an uncached `nix search nixpkgs-flake-name keyword`,
```
trace: warning: qt5 now uses makeScopeWithSplicing which does not have "overrideScope'", use "overrideScope".
```
will pop up between the search results.

### Steps To Reproduce

Note that warning won't shows up again after the search is cached.

Steps to reproduce the behavior:
1. Use experimental features nix-command and flakes.
2. `nix search github:NixOS/nixpkgs/nixos-unstable foo`.
3. See error.

### Expected behavior

The warning not popping up during `nix search`.

### Screenshots
```
 legacyPackages.x86_64-linux.home-assistant-component-tests.foobot (2023.7.1)
  Open source home automation that puts local control and privacy first

* legacyPackages.x86_64-linux.jimtcl (0.82)
  An open source small-footprint implementation of the Tcl programming language
trace: warning: qt5 now uses makeScopeWithSplicing which does not have "overrideScope'", use "overrideScope".

* legacyPackages.x86_64-linux.mympd (10.3.3)
  A standalone and mobile friendly web mpd client with a tiny footprint and advanced features
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230604.e7603eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/nix/store/yd0l7092ykql0k60fn1jxlqxl16wp4vn-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242320
