From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rescursiveUpdateUntil` tries to merge non-set types
Date: Sun, 17 Apr 2022 11:52:08 +0000
Message-ID: <169044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169044
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`recursiveUpdateUntil` seems to naively merge values which are not sets and therefore fails.

### Steps To Reproduce
```
nix-repl> :lf nixpkgs
nix-repl> lib.recursiveUpdateUntil (path: l: r: false) {foo = 1;} {foo = 2;}
error: value is an integer while a set was expected
```
### Expected behavior
```
nix-repl> :lf nixpkgs
nix-repl> lib.recursiveUpdateUntil (path: l: r: false) {foo = 1;} {foo = 2;}
{foo = 1;}
```
### Additional context
`recursiveUpdate` (without `Until`), does not have that problem and stops the recursion if something is not a set.

I propse that either:
  - the documentation of `recusiveUpdateUntil` should be updated to clearly state that the user needs to take care of stopping the recursion in any case
  - or `recursiveUpdateUntil` is updated to stop recursion when encountering anything else than an attrset, so it will behave similar to `recursiveUpdate`.

### Notify maintainers

@nbp @infinisil
### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.110, NixOS, 21.11 (Porcupine), 21.11.20220413.a62ce97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220318_963b8aa`
 - channels(root): `"nixos-22.05pre353535.48d63e924a2"`
 - nixpkgs: `/nix/store/ps3i3zj8c9swr3a39kybnsv7ys0pw1p3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169044
