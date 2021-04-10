From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-unstable broken on freebsd
Date: Sat, 10 Apr 2021 19:20:21 +0000
Message-ID: <119075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119075
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nixpkgs-unstable broken on freebsd
**To Reproduce**
```
nix-channel --add https://nixos.org/channels/nixpkgs-unstable

nix-channel --update                                          
unpacking channels...
created 1 symlinks in user environment

nix-env -u
error: attribute 'override' missing, at /nix/store/4s7yf9rm9mvlshn9akzhial01a7l92dg-nixpkgs-21.05pre281594.6fc2b7ecc2a/nixpkgs/pkgs/top-level/all-packages.nix:12380:5

```
**Expected behavior**
usual nix operations

**Additional context**
nix built from ports tree
```
nix --version
nix (Nix) 2.3.10

nix-instantiate --eval --strict -E builtins.currentSystem
"x86_64-freebsd"

```
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
nix-shell -p nix-info --run "nix-info -m"
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:13
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119075
