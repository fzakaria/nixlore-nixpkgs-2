From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09][21.03] PRIME render offload doesn't work on latest builds
Date: Sat, 04 Dec 2021 15:18:34 +0000
Message-ID: <98942.c986043986@nixpkgs.nixlore.dev>
In-Reply-To: <98942@nixpkgs.nixlore.dev>
References: <98942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98942#issuecomment-986043986
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I understood a few more things today:
- I `strace`d nvidia-smi to understand what made it succeed or fail as a user, and what made it help things when launched in root
```
strace -f -e trace=file nvidia-smi 2>&1 |grep nvidia0                                                                                                                                                          288ms  Sat 04 Dec 2021 04:11:06 PM CET
stat("/dev/nvidia0", 0x7fff3503e2b0)    = -1 ENOENT (No such file or directory)
mknodat(AT_FDCWD, "/dev/nvidia0", S_IFCHR|0666, makedev(0xc3, 0)) = -1 EACCES (Permission denied)
stat("/dev/nvidia0", 0x7fff3503e2e0)    = -1 ENOENT (No such file or directory)
```
- It appears that `nvidia-smi` tried to open `/dev/nvidia0` and if this node is not present:
  - if not `root`: fail
  - if root: mknod it

```
sudo strace -f -e trace=file nvidia-smi 2>&1 |grep nvidia0                                                                                                                                                             Sat 04 Dec 2021 04:11:48 PM CET
[sudo] password for paulg: 
stat("/dev/nvidia0", 0x7fffebdc7d00)    = -1 ENOENT (No such file or directory)
mknodat(AT_FDCWD, "/dev/nvidia0", S_IFCHR|0666, makedev(0xc3, 0)) = 0
chmod("/dev/nvidia0", 0666)             = 0
chown("/dev/nvidia0", 0, 0)             = 0
openat(AT_FDCWD, "/dev/nvidia0", O_RDWR|O_CLOEXEC) = 4
stat("/dev/nvidia0", {st_mode=S_IFCHR|0666, st_rdev=makedev(0xc3, 0), ...}) = 0
openat(AT_FDCWD, "/dev/nvidia0", O_RDWR|O_CLOEXEC) = 7
stat("/dev/nvidia0", {st_mode=S_IFCHR|0666, st_rdev=makedev(0xc3, 0), ...}) = 0
openat(AT_FDCWD, "/dev/nvidia0", O_RDWR|O_CLOEXEC) = 8

```

other programs using the nvidia libs will also try to open `/dev/nvidia0`.
```
strace -f -e trace=file nvidia-offload glxgears -info 2>&1 |grep nvidia0                                                                                                                                   296ms  Sat 04 Dec 2021 04:11:00 PM CET
stat("/dev/nvidia0", 0x7ffd0df9ed80)    = -1 ENOENT (No such file or directory)
mknodat(AT_FDCWD, "/dev/nvidia0", S_IFCHR|0666, makedev(0xc3, 0)) = -1 EACCES (Permission denied)
stat("/dev/nvidia0", 0x7ffd0df9edb0)    = -1 ENOENT (No such file or directory)
stat("/dev/nvidia0", 0x7ffd0df9eda0)    = -1 ENOENT (No such file or directory)
mknodat(AT_FDCWD, "/dev/nvidia0", S_IFCHR|0666, makedev(0xc3, 0)) = -1 EACCES (Permission denied)
stat("/dev/nvidia0", 0x7ffd0df9edd0)    = -1 ENOENT (No such file or directory)
```

`/dev/nvidia0` is supposed to be created through this udev rule: https://github.com/NixOS/nixpkgs/blob/nixos-21.11/nixos/modules/hardware/video/nvidia.nix#L360, but:
- sometimes it works and nvidia0 is created
- sometimes it doesn't and nothing is created
  - if the card has id 0 in `/sys/class/drm/card*`, then creating the node manually or with `sudo nvidia-smi` will make `nvidia-offload` work
  - if the card has another id, I dont know how to make things work, just reboot and hope that the id will be 0 the next time
- sometimes nvidia1 is created and creating nvidia0 manually will not help.. again, reboot and hope for the best
