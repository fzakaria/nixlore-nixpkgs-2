From: "chr4" <chr4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: salt package tries finding libcrypto.so instead of libcrypto.dylib on macOS
Date: Fri, 02 Dec 2022 22:13:43 +0000
Message-ID: <204186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204186
X-GitHub-Login: chr4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`salt` package tries finding libcrypto.so instead of libcrypto.dylib on macOS.

This results in the following error when trying to run `salt`, `salt-ssh`, etc:

```
  File "/nix/store/$HASH-salt-3005.1/lib/python3.10/site-packages/salt/utils/rsax931.py", line 80, in _find_libcrypto
    raise OSError("Cannot locate OpenSSL libcrypto")
OSError: Cannot locate OpenSSL libcrypto
```

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-env -i salt`
2. `salt`

### Expected behavior

Correct lib is loaded, `salt` works/

### Additional context

When manually changing line `89` in `rsax931.py` to use `.dylib` instead of `.so` it works.

### Notify maintainers

@globin 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(chr4): `"nixos-22.11"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204186
