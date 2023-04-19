From: "tgys" <tgys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webex: application doesn't start
Date: Wed, 19 Apr 2023 12:31:46 +0000
Message-ID: <227055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227055
X-GitHub-Login: tgys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The application window doesn't appear, if I run strace webex, I get https://0x0.st/H8YO.out
last few lines:
`
write(3, "2023-04-19T12:20:21.519Z Found 1"..., 77) = 77
write(3, "2023-04-19T12:20:21.519Z \n", 26) = 26
write(3, "2023-04-19T12:20:21.519Z Directo"..., 171) = 171
write(3, "2023-04-19T12:20:21.519Z \n", 26) = 26
write(3, "2023-04-19T12:20:21.519Z Examini"..., 122) = 122
write(3, "2023-04-19T12:20:21.519Z Locatio"..., 92) = 92
write(3, "2023-04-19T12:20:21.519Z Conside"..., 187) = 187
write(3, "2023-04-19T12:20:21.519Z \n", 26) = 26
write(3, "2023-04-19T12:20:21.519Z *******"..., 57) = 57
write(3, "2023-04-19T12:20:21.519Z \n", 26) = 26
write(3, "2023-04-19T12:20:21.519Z Explici"..., 139) = 139
write(3, "2023-04-19T12:20:21.519Z \n", 26) = 26
write(3, "2023-04-19T12:20:21.519Z Marked "..., 66) = 66
readlink("/nix", 0x7ffe15abbaa0, 1023)  = -1 EINVAL (Invalid argument)
readlink("/nix/store", 0x7ffe15abbaa0, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/iycd2x0yqavic4nm973yhpknm7jvaiaf-webex-43.2.0.25211", 0x7ffe15abbaa0, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/iycd2x0yqavic4nm973yhpknm7jvaiaf-webex-43.2.0.25211/opt", 0x7ffe15abbaa0, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/iycd2x0yqavic4nm973yhpknm7jvaiaf-webex-43.2.0.25211/opt/Webex", 0x7ffe15abbaa0, 1023) = -1 EINVAL (Invalid argument)
readlink("/nix/store/iycd2x0yqavic4nm973yhpknm7jvaiaf-webex-43.2.0.25211/opt/Webex/lib", 0x7ffe15abbaa0, 1023) = -1 EINVAL (Invalid argument)
faccessat2(AT_FDCWD, "/nix/store/iycd2x0yqavic4nm973yhpknm7jvaiaf-webex-43.2.0.25211/opt/Webex/lib/", F_OK, AT_EACCESS) = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7f72d1f51a10) = 116819
write(3, "2023-04-19T12:20:21.520Z Process"..., 85) = 85
write(3, "2023-04-19T12:20:21.520Z \n", 26) = 26
write(3, "2023-04-19T12:20:21.520Z *** CLE"..., 52) = 52
write(3, "2023-04-19T12:20:21.520Z \n", 26) = 26
write(3, "2023-04-19T12:20:21.520Z Exiting"..., 43) = 43
close(3)                                = 0
openat(AT_FDCWD, "/home/tei/.local/share/Webex/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
newfstatat(3, "", {st_mode=S_IFDIR|0700, st_size=4096, ...}, AT_EMPTY_PATH) = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/tei/.local/share/Webex/hostLogs/", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
newfstatat(3, "", {st_mode=S_IFDIR|0700, st_size=4096, ...}, AT_EMPTY_PATH) = 0
close(3)                                = 0
openat(AT_FDCWD, "/home/tei/.local/share/Webex/hostLogs/webexhost.txt", O_WRONLY|O_CREAT|O_APPEND, 0666) = 3
lseek(3, 0, SEEK_END)                   = 292
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=3664, ...}, 0) = 0
newfstatat(3, "", {st_mode=S_IFREG|0644, st_size=292, ...}, AT_EMPTY_PATH) = 0
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=3664, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=3664, ...}, 0) = 0
write(3, "2023-04-19 13:20:21 ... AFTER EN"..., 154) = 154
close(3)                                = 0
exit_group(0)                           = ?
+++ exited with 0 +++
`

### Steps To Reproduce
Steps to reproduce the behavior:
1. install webex (from nixos-unstable)
2. run webex

### Expected behavior
webex starts

### Notify maintainers
@uvnikita

### Metadata
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.24, NixOS, 23.05 (Stoat), 23.05.20230417.f00994e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixos, unstable"`
 - channels(tei): `"nixos, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/unstable`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227055
