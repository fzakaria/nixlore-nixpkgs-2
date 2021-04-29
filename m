From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild fails if current directory is on a sshfs mount
Date: Thu, 29 Apr 2021 09:02:06 +0000
Message-ID: <121142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121142
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
``nixos-rebuild boot`` fails when run from a directory that is on a sshfs mount

**To Reproduce**
```
~# sshfs remote:~/fs /remotefs
~# cd /remotefs
/remotefs # nixos-rebuild boot
...
building '/nix/store/....-20.09.3975.17b101e29df.drv'...
updating GRUB 2 menu...
cannot stat initial working directory for /remotefs: Permission denied at /nix/store/n6z6v14fxiwfg3j6046c6pdkb7wyvmx7-perl-5.32.0/lib/perl5/5.32.0/File/Temp.pm line 916.
```

Strangely enough, the problem is not reproducible with a read-only bind mount.

**Expected behavior**
``nixos-rebuild`` does not needlessly attempt to access the current directory, and completes without error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121142
