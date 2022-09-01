From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell runs old version
Date: Thu, 01 Sep 2022 05:00:03 +0000
Message-ID: <189221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189221
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have the latest unstable channel.
```
[root@gaming:~]# nix-channel --update nixos-unstable
unpacking channels...

[root@gaming:~]# nix-instantiate --eval -E '(import <nixos-unstable> {}).lib.version'
"22.11pre405311.97747d3209e"
```
```
[davidak@gaming:~/code/pyzufall]$ nix-shell '<nixos-unstable>' -p scorecard --run "scorecard version"
         __  ____     ____    ___    ____    _____    ____      _      ____    ____
        / / / ___|   / ___|  / _ \  |  _ \  | ____|  / ___|    / \    |  _ \  |  _ \
       / /  \___ \  | |     | | | | | |_) | |  _|   | |       / _ \   | |_) | | | | |
  _   / /    ___) | | |___  | |_| | |  _ <  | |___  | |___   / ___ \  |  _ <  | |_| |
 (_) /_/    |____/   \____|  \___/  |_| \_\ |_____|  \____| /_/   \_\ |_| \_\ |____/
./scorecard: Security Scorecards

GitVersion:    v4.2.0
GitCommit:     44ad5f53ad75aa220fc16c1bd2ab3facdf4d69c1
GitTreeState:  clean
BuildDate:     2022-04-22T23:22:43Z
GoVersion:     go1.17.10
Compiler:      gc
Platform:      linux/amd64
```
the version should be 4.6.0 according to https://search.nixos.org/packages?channel=unstable&show=scorecard&from=0&size=50&sort=relevance&type=packages&query=scorecard

maybe i'm doing something obvious wrong and i don't see it because i'm too tired

or it could be that it is actually the right version, but the output is wrong (had that before with go programs). but it has a check for that which does not fail

`nix build -f "<nixos-unstable>" scorecard`

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@06kellyjac

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.62, NixOS, 22.05 (Quokka), 22.05.2711.294ef54a1e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189221
