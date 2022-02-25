From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam package throws bad to comprehend error on unsupported arch
Date: Fri, 25 Feb 2022 08:29:31 +0000
Message-ID: <161803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161803
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when trying to build steam for aarch64 a bad error in another place is thrown

### Steps To Reproduce
Steps to reproduce the behaviour:
1. accident accidentally add steam on aarch64-linux

```
$ nixos-rebuild build --flake .#rpi             
building the system configuration...
warning: Git tree '/home/ronny/Projects/RonnyPfannschmidt/nixos' is dirty
error: i686 Linux package set can only be used with the x86 family.
```

the trace ends up somewhere in the fhs builder bubble wrap scripts

### Expected behaviour
(happens when trying to add sublime to the set)
```
Package ‘steam...’ in /nix/store/... is not supported on ‘aarch64-linux’, refusing to evaluate.
```


i suspect setting platforms might work

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161803
