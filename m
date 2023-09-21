From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uwufetch: Aborts with buffer overflow
Date: Thu, 21 Sep 2023 16:19:18 +0000
Message-ID: <256531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256531
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`uwufetch` aborts immediately with a buffer overflow.
```
↪ env LANG=C nix-shell '<unstable>' -p uwufetch --run uwufetch
*** buffer overflow detected ***: terminated
/tmp/nix-shell-54807-0/rc: line 3: 56031 Aborted                 (core dumped) uwufetch
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p uwufetch`
2. `uwufetch`

### Expected behavior
Shouldn't abort immediately, should print system details like other `*fetch` programs.

### Screenshots
n/a

### Additional context
Happens with `uwufetch` from 23.05, unstable & master.

### Notify maintainers

CC @lourkeur

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.46-xanmod1, NixOS, 23.05 (Stoat), 23.05.2918.4cdad15f34e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256531
