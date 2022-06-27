From: "penglei" <penglei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: version-management/git-and-tools/tig: crash on m1 while entering Search mode
Date: Mon, 27 Jun 2022 02:34:19 +0000
Message-ID: <179274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179274
X-GitHub-Login: penglei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
tig crash on macOS (m1)

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p tig
2. cd  ANY_GIT_REPO
3. tig
4.  type "/" to enter search mode

### Expected behavior
Don't crash

### Screenshots
![image](https://user-images.githubusercontent.com/1140325/175849057-71444de5-681b-45d0-a9e9-a15294aa659f.png)

### Additional context
Exception Type:        EXC_BAD_ACCESS (SIGSEGV)
Exception Codes:       KERN_INVALID_ADDRESS at 0x082a0d5c00ab0a2b -> 0x00000d5c00ab0a2b (possible pointer authentication failure)
Exception Codes:       0x0000000000000001, 0x082a0d5c00ab0a2b
Exception Note:        EXC_CORPSE_NOTIFY

Termination Reason:    Namespace SIGNAL, Code 11 Segmentation fault: 11
Terminating Process:   exc handler [46014]

VM Region Info: 0xd5c00ab0a2b is not in any region.  Bytes after previous region: 14207763024428  Bytes before following region: 90864316904917
      REGION TYPE                    START - END         [ VSIZE] PRT/MAX SHRMOD  REGION DETAIL
      commpage (reserved)        1000000000-7000000000   [384.0G] ---/--- SM=NUL  ...(unallocated)
--->  GAP OF 0x5f9000000000 BYTES
      MALLOC_NANO              600000000000-600008000000 [128.0M] rw-/rwx SM=PRV

Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   ???                           	       0x100b84c6c _rl_init_terminal_io + 272
1   ???                           	       0x100b84c60 _rl_init_terminal_io + 260
2   ???                           	       0x100b6fc2c readline_initialize_everything + 164
3   ???                           	       0x100b6edd0 rl_initialize + 44
4   ???                           	       0x100b6ed48 readline + 36
5   ???                           	       0x100981ce4 read_prompt + 80
6   ???                           	       0x10098aaa0 search_view + 56
7   ???                           	       0x100971680 main + 2608
8   dyld                          	       0x100d61088 start + 516

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.14 MiB unpacked):
  /nix/store/9if22kyz7lim0ja29f28yvzpfhq264as-nix-info
  /nix/store/z3cwlvdxrc3dcwq719wq9q63v7ynn54w-DarwinTools-1
copying path '/nix/store/z3cwlvdxrc3dcwq719wq9q63v7ynn54w-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/9if22kyz7lim0ja29f28yvzpfhq264as-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(penglei): `"home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179274
