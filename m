From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.directfb
Date: Sat, 25 Feb 2023 15:48:07 +0000
Message-ID: <218274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218274
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. nix build .#pkgsMusl.directfb

### Build log

* Logs at version 1.7.7: https://termbin.com/fcskz

* After upgrade to last commit (b24f57f8335ef81acab10f395810a7fc2571fe5c): 

  - After patch: https://git.alpinelinux.org/aports/plain/community/directfb/0001-directfb-fix-musl-compile.patch
    - ```error: 'PTHREAD_RECURSIVE_MUTEX_INITIALIZER_NP' undeclared here```
  - After adaptation of patch:
    - https://git.alpinelinux.org/aports/plain/community/directfb/0002-Fix-musl-PTHREAD_RECURSIVE_MUTEX_INITIALIZER_NP-comp.patch
    - Patch adapted: https://termbin.com/llvap
    - ```error: implicit declaration of function 'DIRECT_RECURSIVE_MUTEX_INITIALIZER';```
      Logs: https://termbin.com/80fkv

### Additional context

* Affects downstream: pkgsMusl.{webkitgtk,erlang,elixir}
* I will do a bisect of this problem later.

### Notify maintainers
@bjornfor

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.2.0, NixOS, 23.05 (Stoat), 23.05.20230223.7607a63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/store/gpvjq2g2w70wf951a7v72wyh9mki443k-source`
```

### References

* Upstream: https://github.com/deniskropp/DirectFB
* Alpine: https://git.alpinelinux.org/aports/tree/community/directfb?h=master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218274
