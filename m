From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/zigbee2mqtt: apply rfc42 and harden systemd unit
Date: Thu, 29 Apr 2021 22:46:13 +0000
Message-ID: <120529.c829643538@nixpkgs.nixlore.dev>
In-Reply-To: <120529@nixpkgs.nixlore.dev>
References: <120529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120529#issuecomment-829643538
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it cannot access `/dev/serial` at all. I've tried it with `/dev/ttyUSB0` and that belonged to to `root:dialout`, so no problem there. I think the problem is, that the symlink is completely owned by `root:root`, and that gets mapped into the mount namespace. A symlink, that points to a device that didn't get mounted into the mount namespace at all.

```
total 0
drwxr-xr-x 8 root root  400 Apr 30 00:44 .
drwxr-xr-x 1 root root  114 May 20  2020 ..
drwxr-xr-x 2 root root  180 Apr 30 00:44 char
lrwxrwxrwx 1 root root   13 Apr 30 00:44 fd -> /proc/self/fd
crw-rw-rw- 1 root root 1, 7 Apr 30 00:44 full
drwxr-xr-x 2 root root    0 Jan  1  1980 hugepages
lrwxrwxrwx 1 root root   28 Apr 30 00:44 log -> /run/systemd/journal/dev-log
drwxrwxrwt 2 root root   40 Jan  1  1970 mqueue
crw-rw-rw- 1 root root 1, 3 Apr 30 00:44 null
crw-rw-rw- 1 root root 5, 2 Apr 30 00:44 ptmx
drwxr-xr-x 2 root root    0 Jan  1  1970 pts
crw-rw-rw- 1 root root 1, 8 Apr 30 00:44 random
drwx------ 3 root root   60 Apr 30 00:44 serial
drwxrwxrwt 2 root root  160 Apr 29 21:46 shm
lrwxrwxrwx 1 root root   15 Apr 30 00:44 stderr -> /proc/self/fd/2
lrwxrwxrwx 1 root root   15 Apr 30 00:44 stdin -> /proc/self/fd/0
lrwxrwxrwx 1 root root   15 Apr 30 00:44 stdout -> /proc/self/fd/1
crw-rw-rw- 1 root root 5, 0 Apr 30 00:44 tty
crw-rw-rw- 1 root root 1, 9 Apr 30 00:44 urandom
crw-rw-rw- 1 root root 1, 5 Apr 30 00:44 zero
ls: cannot open directory '/dev/serial': Permission denied
ls: cannot access '/dev/serial/by-id/': Permission denied
```

F.CK. I thought the solution was so elegant. If that doesn't work my second idea would be

```nix
{
        DeviceAllow = [
          "char-ttyUSB rw"
          "char-ttyAMA rw"
          "char-ttyAMC rw"
        ];
}
```
