From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnucash: Getting quotes is broken in 22.05
Date: Sat, 04 Jun 2022 11:46:18 +0000
Message-ID: <176230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176230
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On NixOS 22.05, getting financial quotes in gnucash no longer works because the `gnc-fq-*` helper scripts are now binary wrappers, but gnucash calls `perl gnc-fq-...` so this fails.

```
$ file ./result/bin/gnc-fq-check 
./result/bin/gnc-fq-check: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/lyl6nysc3i3aqhj6shizjgj0ibnf1pvg-glibc-2.34-210/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, with debug_info, not stripped
```

Commit 7b74a76d9b8d6dfc097a6578e3f3999392d7cfad suggests that `dontWrapGApps = true` should avoid this, but for some reason the scripts still get wrapped with binaries.

### Notify maintainers

@StephenWithPH, @AndersonTorres 

### Metadata

NixOS 22.05.20220602.40e2b1a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176230
