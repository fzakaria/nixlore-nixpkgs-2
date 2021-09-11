From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.generators.toGitINI hangs on derivations
Date: Sat, 11 Sep 2021 15:26:53 +0000
Message-ID: <137390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137390
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`lib.generators.toGitINI` hangs when given a derivation because of infinite recursion

### Steps To Reproduce
```nix
lib.generators.toGitINI { a.b = hello; }
```
### Expected behavior

either error or treat it as a string, which all other generators seem to do
```
nix-repl> lib.generators.toDhall { } hello
error: stack overflow (possible infinite recursion)
```
```
nix-repl> lib.generators.toPlist { } hello
error: stack overflow (possible infinite recursion)
```
```
nix-repl> lib.generators.toPretty { } hello
"<derivation /nix/store/6zfl66ni351nk0i2wa7ssbaacgysrcm5-hello-2.10.drv>"
```
```
nix-repl> lib.generators.toJSON { } hello
"\"/nix/store/bhv855cc7a44yz6r5pm4vga9qx66zw91-hello-2.10\""
```
```
nix-repl> lib.generators.toYAML { } hello
"\"/nix/store/bhv855cc7a44yz6r5pm4vga9qx66zw91-hello-2.10\""
```
### Notify maintainers

@zimbatm

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.05.1153.0ccd0d91361, nixpkgs-21.11pre297098.7e567a3d092"`
 - nixpkgs: `/nix/store/6dcqil119qr3sad2lp9ykkkc852ppmqm-source`
```
Maintainer information:
```yaml
attribute: lib.generators.toGitINI
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137390
