From: "dhlin" <dhlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fzf has several unnecessary load dependencies
Date: Wed, 31 May 2023 16:13:05 +0000
Message-ID: <235225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235225
X-GitHub-Login: dhlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Starting version 0.37.0 (or 0.36.0 which is not packaged, or 0.35.1 which had several packaging script update but no version update),  binary `fzf` have several unnecessary load dependencies

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.fzf`
2.
```
ldd /nix/store/n9ljdjr0r93a4cimkgb6ln2qrg9dqhhz-fzf-0.41.1/bin/fzf
	linux-vdso.so.1 (0x00007fffff194000)
	libresolv.so.2 => /lib/x86_64-linux-gnu/libresolv.so.2 (0x00007fbd34359000)
	libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x00007fbd34354000)
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007fbd3412c000)
	/nix/store/yaz7pyf0ah88g2v505l38n0f3wg2vzdj-glibc-2.37-8/lib/ld-linux-x86-64.so.2 => /lib64/ld-linux-x86-64.so.2 (0x00007fbd34374000)
```
### Expected behavior
It should not have these dependencies, as like in version 0.35.1
```
ldd /nix/store/zcain1qw5ckbvy38hqhaysv3hjccm9ww-fzf-0.35.1/bin/fzf
	not a dynamic executable
```### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Go binary usually should be standalone binary and doesn't have load dependencies

### Notify maintainers
@zowoq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-72-generic, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/home/ubuntu/.nix-defexpr/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235225
