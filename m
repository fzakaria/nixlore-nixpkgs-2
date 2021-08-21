From: "werner291" <werner291@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mathematica stuck on initialization
Date: Sat, 21 Aug 2021 11:32:54 +0000
Message-ID: <135068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135068
X-GitHub-Login: werner291
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On latest master of nixpkgs, Mathematica shows the splash screen with "Initializing internal preferences..." on which it will then hang for what appears to be forever, and can only be terminated with a KILL signal.CPU-usage is near-zero, appears to just hang.

The following shows up on the terminal:
```
sort: symbol lookup error: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
wc: symbol lookup error: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
sort: symbol lookup error: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
wc: symbol lookup error: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
sh: /bin/uname: No such file or directory
uname: symbol lookup error: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
Cannot determine operating system.
Killed # <-- I did that after a few minutes
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add Mathematica 12.3.1 install script to the nix store manually
2. Install `mathematica` from master
3. Run `mathematica` in terminal

### Expected behavior

Mathematica starts up

### Screenshots

![image](https://user-images.githubusercontent.com/1017401/130320334-efb5073f-2eff-4f3e-a2f9-7e8e63ff2aa9.png)

### Notify maintainers

@herberteuler

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.1817.2262d7863a6 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(root): `"nixos-21.05.1817.2262d7863a6, nixos-master"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135068
