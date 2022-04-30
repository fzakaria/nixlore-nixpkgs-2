From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stdenv/check-meta: add a warning for maintainerless derivations
Date: Sat, 30 Apr 2022 07:05:31 +0000
Message-ID: <170992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170992
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This makes stdenv.mkDerivation emit warnings when a package does not
have any maintainers in order to encourage these core packages to be adopted.

Evaluating `pkgs.hello` currently results in 12 warnings, demonstrating
the need for this.

This behavior is gated behind a `showDerivationWarnings` nixpkgs config option
to reduce unnecessary output for end users.


Example output:
```
ckie@cookiemonster ~/git/nixpkgs -> nix-build --expr '(import ./. { config = {showDerivationWarnings = true;};}).hello'
trace: Package ed-1.18 in /home/ckie/git/nixpkgs/pkgs/applications/editors/ed/default.nix:23 has no maintainers, continuing anyway.
trace: Package patch-2.7.6 in /home/ckie/git/nixpkgs/pkgs/tools/text/gnupatch/default.nix:44 has no maintainers, continuing anyway.
[...]
/nix/store/g124820p9hlv4lj8qplzxw1c44dxaw1k-hello-2.12
```
cc @lheckemann, thanks for the idea.

###### TODO

- [ ] ~~Figure out why a warning for `python3-minimal-3.9.12` is emitted even though it does have a maintainer~~ *Not block-worthy*
- [x] Add a way to suppress warnings?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170992
base-commit: 27103e676a9b585ee1c406401073495d4f7b546a
