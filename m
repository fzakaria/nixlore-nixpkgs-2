From: "dstcruz" <dstcruz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emacs or emacs29 on x86_64-darwin
Date: Wed, 06 Sep 2023 16:20:47 +0000
Message-ID: <253656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253656
X-GitHub-Login: dstcruz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build emacs

### Build log

```
error: builder for '/nix/store/bdvy9rqb7kq0hwwc5h33b2as3n6ra6pr-emacs-28.2.drv' failed with exit code 1;
       last 10 log lines:
       > checking for struct ifreq.ifr_netmask... no
       > checking for struct ifreq.ifr_broadaddr... yes
       > checking for struct ifreq.ifr_addr... yes
       > checking for struct ifreq.ifr_addr.sa_len... yes
       > checking whether gcc understands -MMD -MF... yes
       > checking for X... no
       > checking for AppKit/AppKit.h... no
       > configure: error: The include files (AppKit/AppKit.h etc) that
       > are required for a Nextstep build are missing or cannot be compiled.
       > Either fix this, or re-configure with the option '--without-ns'.
       For full logs, run 'nix log /nix/store/bdvy9rqb7kq0hwwc5h33b2as3n6ra6pr-emacs-28.2.drv'.
```

### Additional context

Getting the same error when trying to build emacs or emacs29

### Notify maintainers

Long list of maintainers... shy to spam all of them here. Is there any one in specific that pays attention to the darwin builds?

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-info -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(dansan): `""`
 - channels(root): `""`
 - nixpkgs: `not found
```

^ my system in managed via flake, the current build break happens with flake.lock:

```console
    "nixpkgs": {
      "locked": {
        "lastModified": 1693844670,
        "narHash": "sha256-t69F2nBB8DNQUWHD809oJZJVE+23XBrth4QZuVd6IE0=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "3c15feef7770eb5500a4b8792623e2d6f598c9c1",
        "type": "github"
      },
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253656
