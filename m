From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vlang 0.2.2 is broken
Date: Mon, 26 Jul 2021 02:55:53 +0000
Message-ID: <131539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131539
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
V toolchain (incl. REPL, new project, doctor, module management) doesn't work properly being installed from Nix, as tools folder is write-protected.

### Steps To Reproduce
Steps to reproduce the behavior:
1. get nixpkgs at d8f8f31af9d77a48220e4e8a301d1e79774cb7d2
2. get `vlang` from these nixpkgs
3. try running `v`

### Expected behavior
V utils such as REPL run properly.

### Screenshots
```bash
[nix-shell:~]$ LANG= v
Welcome to the V REPL (for help with V itself, type `exit`, then run `v help`).
failed    cmd: "/nix/store/9hlj0981a37a5npiy2ylqjs9y1fs524n-vlang-weekly.2021.25/lib/v" "/nix/store/9hlj0981a37a5npiy2ylqjs9y1fs524n-vlang-weekly.2021.25/lib/cmd/tools/vrepl.v"
failed   code: 1
V panic: builder error: folder `/nix/store/9hlj0981a37a5npiy2ylqjs9y1fs524n-vlang-weekly.2021.25/lib/cmd/tools` is not writable

v hash: 19dca02
addr2line: 'v': No such file
v() [0x5c65a7]
addr2line: 'v': No such file
v() [0x512e8e]
addr2line: 'v': No such file
v() [0x40256e]
                                                        | 0x7f8465ab2ded | /nix/store/wvgyhnd3rn6dhxzbr5r71gx2q9mhgshj-glibc-2.32-48/lib/libc.so.6(__libc_start_main+0xed) 
addr2line: 'v': No such file
v() [0x4025aa]

[nix-shell:~]$ LANG= v new
failed    cmd: "/nix/store/9hlj0981a37a5npiy2ylqjs9y1fs524n-vlang-weekly.2021.25/lib/v" "/nix/store/9hlj0981a37a5npiy2ylqjs9y1fs524n-vlang-weekly.2021.25/lib/cmd/tools/vcreate.v"
failed   code: 1
V panic: builder error: folder `/nix/store/9hlj0981a37a5npiy2ylqjs9y1fs524n-vlang-weekly.2021.25/lib/cmd/tools` is not writable

<!-- same output down here-->
```
### Additional context
The possible solution is to pre-compile utils somehow (but there are many of them).

### Notify maintainers

@chiiruno @nagy

### Metadata
```console
[user@ckopo-nix:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.122, NixOS, 20.09.4346.d6a5be86b6a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"home-manager-20.09, nixos-20.09.4346.d6a5be86b6a"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131539
