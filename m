From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to create a dev shell for jesec-rtorrent
Date: Thu, 23 Jun 2022 21:42:26 +0000
Message-ID: <178804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178804
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It's not possible to create a dev shell using `mkShell` for `jesec-rtorrent` since the `libtorrent` it uses is not exposed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create this shell.nix file in a folder
```
{ pkgs ? import <nixpkgs> { } }:

with pkgs;

in mkShell {
  packages = [
    cmake
    ninja
    curl
    jesec-rtorrent.libtorrent
    ncurses
    nlohmann_json
    xmlrpc_c
    # Needed to avoid errors with xml2-config: command not found
    libxml2.dev
    mimalloc

    # For the tests
    gtest
  ];
}
```
3. Change the current directory to the folder containing the above file and run `nix-shell`

### Expected behavior
A nix-shell with the `libtorrent` used to build `jesec-rtorrent`.

### Screenshots
N/A

### Additional context
[This is the commit](https://github.com/NixOS/nixpkgs/pull/169236/commits/69e661230508bf2c4b7b8dbb0518de6c951986ce) that made the libtorrent package inaccessible.

### Notify maintainers
@ebzzry @codyopel @winterqt

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.113, NixOS, 22.05 (Quokka), 22.05.998.d17a56d90ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(madiath): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Potential solution
Add a `passthru` attribute that exposes the dependency.
I've submitted a PR with that change.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178804
