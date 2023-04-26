From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix NSS name service (libnss_8.so) is incompatible with Debian/Ubuntu
Date: Wed, 26 Apr 2023 03:26:47 +0000
Message-ID: <229486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229486
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm unable to retrieve my user details with `getent` in a Nix standalone installation on Ubuntu.

**Steps To Reproduce**
```
$ /nix/store/k20hh5k7b4ll7ll5j0x72z3d6f39zazq-getent-glibc-2.37-8/bin/getent passwd <user>

$ /usr/bin/getent passwd <user>
<user>:x:<uid>:<gid>:<name>,:/home/<user>:/bin/bash
```
I do have `nscd` running:
```
sudo systemctl status nscd
● nscd.service - Name Service Cache Daemon
     Loaded: loaded (/lib/systemd/system/nscd.service; enabled; vendor preset: enabled)
     Active: active (running) since Thu 2023-04-20 10:49:44 AEST; 6 days ago
   Main PID: 851 (nscd)
      Tasks: 8 (limit: 38131)
     Memory: 1.1M
     CGroup: /system.slice/nscd.service
             └─851 /usr/sbin/nscd

Apr 20 10:49:44 gillman-tv systemd[1]: Starting Name Service Cache Daemon...
Apr 20 10:49:44 gillman-tv nscd[851]: 851 monitoring file `/etc/services` (1)
Apr 20 10:49:44 gillman-tv nscd[851]: 851 monitoring directory `/etc` (2)
Apr 20 10:49:44 gillman-tv systemd[1]: Started Name Service Cache Daemon.

```
**More info**
Tracing through the files of each of the commands with `strace`:

In system shell:
```
$ strace  getent passwd gil2a4 2>&1 | grep open
openat(AT_FDCWD, "/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/usr/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/etc/nsswitch.conf", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/etc/passwd", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libnss_db.so.2", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libdb-5.3.so", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/lib/x86_64-linux-gnu/libpthread.so.0", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/sys/devices/system/cpu/online", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/var/lib/misc/DB_CONFIG", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/var/lib/misc/passwd.db", O_RDONLY) = 3
openat(AT_FDCWD, "/var/lib/misc/passwd.db", O_RDONLY) = 3
```
In NIx shell:
```
$ strace  getent passwd gil2a4 2>&1 | grep open
openat(AT_FDCWD, "/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/glibc-hwcaps/x86-64-v3/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/glibc-hwcaps/x86-64-v2/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/nix/store/4isa2k1vj05g0hpc5wxjqacb0fq9dg08-glibc-locales-2.37-8/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/etc/nsswitch.conf", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/etc/passwd", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/libnss_db.so.2", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/var/db/passwd.db", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```
The issue seems to be that the passwd.db file location is hard-coded, on Debian systems it is at /var/lib/misc/passwd.db, but on other systems it is at /var/db/passwd.db.
I guess this is what nscd is supposed to solve, but it seems to be ignored. I'm not sure if nscd is actually monitoring /var/run/nscd/socket, it doesn't seem to be referenced above by strace.

**`nix-env --version` output**
nix-env (Nix) 2.13.3
nixpkgs https://nixos.org/channels/nixos-22.11

**Additional context**

I'm having this issue trying to get Emacs to find my home directory, https://github.com/NixOS/nixpkgs/issues/12335
Having nscd running is the proposed solution, but doesn't seem to be working for me.

Maybe relevant? https://github.com/NixOS/nixpkgs/issues/1868

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229486
