From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wayvnc: Broken on a dual monitor setup
Date: Wed, 11 Oct 2023 17:59:19 +0000
Message-ID: <260494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260494
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
wayvnc is borked on my dual monitor hyprland setup

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix run nixpkgs#wayvnc
2. connect to the server using remmina
3. `Fatal glibc error: malloc.c:2593 (sysmalloc): assertion failed: (old_top == initial_top (av) && old_size == 0) || ((unsigned long) (old_size) >= MINSIZE && prev_inuse (old_top) && ((unsigned long) old_end & (pagesize - 1)) == 0)
Aborted (imagem do núcleo gravada)`.  It kind of show something for a very short time window.

Idem for `nix run nixpkgs/master#wayvnc`

### Expected behavior
Server starts and I can connect to it with remmina.

### Screenshots

### Additional context
- Hyprland
- Dual 1366x768 screens

Latest master fails with
```
Warning: ../src/ctl-server.c: 730: Deleting stale control socket path "/run/user/1000/wayvncctl"
malloc(): corrupted top size
Aborted (imagem do núcleo gravada)
```
### Notify maintainers
@NickCao

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
lucasew@riverwood ~ 0$ nix-shell -p  -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.2`
 - nixpkgs: `/nix/store/9gzb6bb0ghi5njm63sghyl7ia47n1ncn-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260494
