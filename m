From: "spott" <spott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: building python twisted fails to build on aarch64-darwin when running twisted.trial
Date: Wed, 16 Nov 2022 03:09:29 +0000
Message-ID: <201436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201436
X-GitHub-Login: spott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Python twisted won't install on a M1 MacBook Pro.

### Steps To Reproduce
See attached gist: https://gist.github.com/spott/9bf63c1d47d0904ab98dcf461ae2c464 for flake.nix and flake.lock

Python twisted build errors out with the `Trace/BPT trap: 5` error when running `python3.10 -m twisted.trial twisted`.

This happens when build is attempted using python 3.9 or python 3.10 (shown), on aarch64-darwin, with (shown) or without the `pkgsx86_64Darwin` package function.

### Expected behavior
Twisted installs.


### Notify maintainers
@SuperSandro2000

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - channels(spott): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201436
