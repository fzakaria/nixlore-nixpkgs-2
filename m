From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux 6.4 memory corruption
Date: Sat, 08 Jul 2023 03:55:55 +0000
Message-ID: <242185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242185
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to [this Arch Linux bug](https://bugs.archlinux.org/task/78973), "per-vma locking during page fault handling" doesn't seem to work properly and can cause firefox to randomly crash.

### Steps To Reproduce
Steps to reproduce the behavior:
1. open firefox
2. firefox randomly crashes after being open for some time

### Expected behavior

firefox to not crash

### Additional context

I can confirm that on my system the relevant config options are set:
```
> cat /proc/config.gz | gzip -d | grep VMA_LOCK
CONFIG_ARCH_SUPPORTS_PER_VMA_LOCK=y
CONFIG_PER_VMA_LOCK=y
# CONFIG_PER_VMA_LOCK_STATS is not set
```
Not sure if this is the correct place to report a bug like this.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.0, NixOS, 23.11 (Tapir), 23.11.20230704.78419ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(beef): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242185
