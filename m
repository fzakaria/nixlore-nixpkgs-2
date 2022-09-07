From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix eval segmentation fault on long line (`nix eval nixpkgs#lispPackages_new.sbclPackages`)
Date: Wed, 07 Sep 2022 03:09:45 +0000
Message-ID: <190092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190092
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Nix tool segfaults when printing a large set.

### Steps to reproduce
```
$ nix eval  nixpkgs#lispPackages_new.sbclPackages
Segmentation fault: 11
```
Another example:
```
$ nix repl
(import <nixpkgs> {}).lispPackages_new.sbclPackages

... outputs a lot, then:

Segmentation fault: 11
$
```
Same if I clone nixpkgs locally and do `import ./. {}`, instead.

### Expected behavior

A very very long output line.

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(hraban): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190092
