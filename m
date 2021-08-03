From: "sleirsgoevy" <sleirsgoevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcj is broken
Date: Tue, 03 Aug 2021 23:02:04 +0000
Message-ID: <132607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132607
X-GitHub-Login: sleirsgoevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

NixOS's wrappers for gcc also apply for gcj, which is a Java compiler. The wrappers add the flag `-D_FORTIFY_SOURCE=2` to gcj's command line, however the Java language does not have a preprocessor, and `-D` means a different thing for gcj. This means that gcj cannot compile anything.

Another issue is that gcj links to zlib by default, but does not pull zlib into the environment. This means that, even if the former issue is silenced with `NIX_HARDENING_ENABLE=0`, compilation still wouldn't work.

### Steps to reproduce

```
$ nix-shell -p gcj
[nix-shell]$ echo 'public class test { public static void main(String[] argv){} }' > test.java
[nix-shell]$ gcj test.java -o test
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.1970.11c662074e2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.1970.11c662074e2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132607
