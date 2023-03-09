From: "duckpuppy" <duckpuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `vhs` is no longer installable on Darwin systems, but isn't marked as such.
Date: Thu, 09 Mar 2023 18:06:00 +0000
Message-ID: <220367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220367
X-GitHub-Login: duckpuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
f1e06fa1101d18071555410abd2af8e24c929433 introduced `chromium` as a dependency of the `vhs` package. `chromium` is not available on the Darwin platform so `vhs` fails to install with an error stating that `chromium` isn't packaged for Darwin.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p vhs` on a darwin system

### Expected behavior
One of two things:
1. `vhs` installs, but does not depend on `chromium` if the system is `*-darwin`
2. `vhs` is marked as being only available on `*-linux` platforms.

### Additional context
```shell
$ nix-shell -p vhs
error: Package ‘chromium-110.0.5481.177’ in /nix/store/daijclw5chp5rqbhwni6xbf9s97h6g66-nixpkgs/nixpkgs/pkgs/applications/networking/browsers/chromium/browser.nix:76 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
### Notify maintainers
@maaslalani @penguwin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(paikens): `"darwin, home-manager, nixpkgs, nur-duckpuppy, nur-gerschtli"`
 - nixpkgs: `/Users/paikens/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220367
