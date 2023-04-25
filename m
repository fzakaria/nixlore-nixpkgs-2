From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [regression] Using `prev.*Platform` in overlays causes infinite recursion in `nixpkgs-unstable`
Date: Tue, 25 Apr 2023 18:18:55 +0000
Message-ID: <228173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228173
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using `prev.*Platform` in overlays causes infinite recursion in `nixpkgs-unstable`, but works fine on "channel" branches

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use e.g. `prev.hostPlatform.isLinux` to conditionally override a package in an overlay
2. Observe infinite recursion on 2362848adf8def2866fabbffc50462e929d7fffb
3. Switch to a "channel", e.g. 29c07054efdbbb8719e8e5487c86878215b7205a from `nixpkgs-22.11-darwin`
4. Observe success

Here's a reproducer https://github.com/rvolosatovs/nixpkgs-overlay-regression (try `nix flake check`)

E.g.:
```
$ nix flake check github:rvolosatovs/nixpkgs-overlay-regression
error: infinite recursion encountered

       at /nix/store/22z4n4mxs2vz3l3lg41dz3mgnq1d4wxs-source/pkgs/top-level/aliases.nix:20:6:

           19|
           20| with self;
             |      ^
           21|
(use '--show-trace' to show detailed location information)
```

```
$ nix flake check --override-input nixpkgs 'github:NixOS/nixpkgs/nixpkgs-22.11-darwin' github:rvolosatovs/nixpkgs-overlay-regression
warning: not writing modified lock file of flake 'github:rvolosatovs/nixpkgs-overlay-regression':
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/2362848adf8def2866fabbffc50462e929d7fffb' (2023-04-21)
  → 'github:NixOS/nixpkgs/29c07054efdbbb8719e8e5487c86878215b7205a' (2023-04-25)
trace: this causes an infinite recursion on `nixpkgs-unstable`
```
### Expected behavior
Success, just like on "channel" branches (see second example above)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228173
