From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Element / Electron segfaults or aborts randomly when starting
Date: Sat, 15 Apr 2023 15:52:13 +0000
Message-ID: <226301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226301
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when starting Element in sway, especially when almost simultaneously switching workspaces, it usually crashes either with SIGAGRT or SIGSEGV with no useful backtrace

### Steps To Reproduce
Steps to reproduce the behavior:
unknown. spamming Element processes in sway might result in this.

### Expected behavior
Element shouldn't crash, not even when switching workspaces while it starts (i.e. hasn't loaded chats yet and just displays a spinner)

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
dmesg on linux-x86-64:
```
[   73.902213] .electron-wrapp[1737]: segfault at 1010109 ip 000055c9d1aa30c2 sp 00007ffe816ca470 error 6 in .electron-wrapped[55c9cd574000+75df000]
[   73.902232] Code: 58 48 89 47 58 48 8b 46 60 48 89 47 60 48 89 4e 60 5d c3 cc cc cc cc cc 55 48 89 e5 53 50 48 89 fb 48 8b 7f 60 48 85 ff 74 0c <f0> ff 4f 08 75 06 48 8b 07 ff 50 30 48 8b 7b 58 48 85 ff 74 0c f0
```
Add any other context about the problem here.

### Notify maintainers

(It doesn't seem like I can properly tag the NixOS Matrix team here)
@Ma27

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.95, NixOS, 23.05 (Stoat), 23.05.20230223.be20d9a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.0pre20230223_b5bbf14`
 - nixpkgs: `/etc/nix-flake-channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226301
