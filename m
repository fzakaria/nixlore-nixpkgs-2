From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git immediately dies on aarch64-darwin
Date: Tue, 03 Jan 2023 23:25:56 +0000
Message-ID: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `git` from nixpkgs master `nix shell github:nixos/nixpkgs/master#git` fails (it is sent signal 9 by the OS)

This appears to be a codesigning issue: (from the system log)
```
Termination Reason:    Namespace CODESIGNING, Code 2 
```
Forcing nix to build git locally solves the problem: `nix-shell --pure --run "git"` with `default.nix`:
```nix
with import <nixpkgs> {}; let
  git = pkgs.git.overrideAttrs (old: {
      rebuildMe = true;
    });
in
  mkShell {
    buildInputs = [git];
  }
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. be on aarch64-darwin
2. run git
3. `zsh: killed     git`

### Expected behavior
git should work

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@NixOS/darwin-maintainers
@primeos
@wmertens
@globin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(jamie): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208951
