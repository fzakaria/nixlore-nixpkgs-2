From: "ezracelli" <ezracelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `autoPatchelfHook`: `RPATH` ordering is non-deterministic
Date: Wed, 15 Mar 2023 20:23:55 +0000
Message-ID: <221373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221373
X-GitHub-Login: ezracelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

~In `pkgs/build-support/setup-hooks/auto-patchelf.py`, when generating `rpath_str` from the `rpath` array,  `dict.fromkeys` is used. This does not preserve the order of the `rpath` entries (dictionaries in Python are unordered).~

~https://github.com/NixOS/nixpkgs/blob/ac718d02867a84b42522a0ece52d841188208f2c/pkgs/build-support/setup-hooks/auto-patchelf.py#L239~

~This means that, if there are multiple matching shared objects in the `RPATH`, the shared object actually referenced is (theoretically) non-deterministic.~

~It's actually indicated in that script that shared objects within the current output path are intended to be prioritized, so this is almost definitely not intended behavior:~

~https://github.com/NixOS/nixpkgs/blob/ac718d02867a84b42522a0ece52d841188208f2c/pkgs/build-support/setup-hooks/auto-patchelf.py#L260-L263~

EDIT: After a bit of a deeper dive, I don't actually think the issue is related to `dict.fromkeys` &mdash; dictionary order actually became guaranteed as of Python 3.7 (sorry, I'm not a Python expert :sob:), and since `autoPatchelfHook` uses `python3` (aka `python310`), that shouldn't affect this. So... no idea of the cause. However, I'm still seeing the wrong version of `libgio-2.0.so.0` linked (as below). Will keep investigating!

---

My use-case is packaging a binary distribution that bundles some of its dependencies, and there's some overlap between the shared objects it bundles and those included in the external dependencies it requires.

```
/nix/store
├ $out
│   ├ bin
│   │   └ $name
│   └ lib
│       └ libgio-2.0.so.0
└ glib-2.74.3
    └ lib
        └ libgio-2.0.so.0
```

These two entries should be swapped:

```console
$ nix log . | grep RPATH
...
setting RPATH to: ...:/nix/store/jzh15bi6zablx3d9s928w3lgqy6and91-glib-2.74.3/lib:$out/lib:...
...
```

`ldd` should find `$out/lib/libgio-2.0.so.0`:

```console
$ ldd $out/bin/$name | grep 'libgio'
libgio-2.0.so.0 => /nix/store/jzh15bi6zablx3d9s928w3lgqy6and91-glib-2.74.3/lib/libgio-2.0.so.0 (0x00007fd47f81c000)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a derivation that contains a shared object in its `$out` directory
2. Add a package containing a shared object with the same name to the derivation's `buildInputs`
3. Add `autoPatchelfHook` to the derivation's `nativeBuildInputs`
4. Build the derivation
5. Run `ldd` on the result

### Expected behavior

* In the build logs, lines beginning with `setting RPATH to:` should _always_ start with entries local to the derivation's `$out` directory
* `ldd` should _always_ indicate that the shared object referenced is the one contained within the derivation's `$out` directory

### Screenshots

N/A

### Additional context

~Looks to have been introduced in a recent rewrite from Bash &rarr; Python: 7b9fd5d1c9802131ca0a01ff08a3ff64379d2df4~

EDIT: See above

### Notify maintainers

@aszlig @layus @Mic92

### Metadata

```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.18, NixOS, 23.05 (Stoat), 23.05.20230312.5a1dc8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221373
