From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Sun, 19 Dec 2021 03:34:22 +0000
Message-ID: <146795.c997323605@nixpkgs.nixlore.dev>
In-Reply-To: <146795@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#issuecomment-997323605
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura 
Be sure to use `UMask=006` to let the user traverse the directories created by `BindPaths=`/`BindReadOnlyPaths=`.
This said, it will be faster and easier to first work only with `systemd-run`:
```shell
$ sudo systemd-run -P -pDynamicUser=1 -pRuntimeDirectory=tetrd -pRootDirectory=/run/tetrd \
  -pMountAPIVFS=1 -pUMask=006 \
  -pBindReadOnlyPaths="/nix/store $(readlink -e $(which route)):/usr/bin/route" \
  /usr/bin/route
Running as unit: run-u9297.service
Kernel IP routing table
Destination     Gateway         Genmask         Flags Metric Ref    Use Iface
...
```

```shell
$ sudo systemd-run -P -pDynamicUser=1 -pRuntimeDirectory=tetrd -pRootDirectory=/run/tetrd \
  -pMountAPIVFS=1 -pUMask=006 \
  -pBindPaths="/nix/store" -pCapabilityBoundingSet="CAP_SYS_PTRACE" -- \
  $(readlink -e $(which strace)) $(readlink -e result/opt/Tetrd/tetrd)
...
stat("/", {st_mode=S_IFDIR|0755, st_size=240, ...}) = 0
stat("/tmp", {st_mode=S_IFDIR|S_ISVTX|0777, st_size=60, ...}) = 0
stat("/tmp/.config", {st_mode=S_IFDIR|0700, st_size=60, ...}) = 0
stat("/tmp/.config/Tetrd", {st_mode=S_IFDIR|0700, st_size=60, ...}) = 0
socket(AF_UNIX, SOCK_STREAM, 0)         = 45
fcntl(45, F_GETFD)                      = 0
fcntl(45, F_SETFD, FD_CLOEXEC)          = 0
readlink("/tmp/.config/Tetrd/SS", 0x7ffd0db2bbf0, 4096) = -1 ENOENT (No such file or directory)
readlink("/tmp/.config/Tetrd/SingletonLock", 0x7ffd0db2ba10, 4096) = -1 ENOENT (No such file or directory)
close(45)                               = 0
uname({sysname="Linux", nodename="losurdo", ...}) = 0
symlink("losurdo-1104870", "/tmp/.config/Tetrd/SingletonLock") = 0
mkdir("/tmp/.org.chromium.Chromium.EyhBUK", 0700) = 0
stat("/tmp/.org.chromium.Chromium.EyhBUK", {st_mode=S_IFDIR|0700, st_size=40, ...}) = 0
read(18, "\316\tA\240|X\223\270", 8)    = 8
unlink("/tmp/.config/Tetrd/SS")         = -1 ENOENT (No such file or directory)
unlink("/tmp/.config/Tetrd/SingletonCookie") = -1 ENOENT (No such file or directory)
symlink("/tmp/.org.chromium.Chromium.EyhBUK/SS", "/tmp/.config/Tetrd/SS") = 0
symlink("13300071416843012558", "/tmp/.config/Tetrd/SingletonCookie") = 0
symlink("13300071416843012558", "/tmp/.org.chromium.Chromium.EyhBUK/SingletonCookie") = 0
socket(AF_UNIX, SOCK_STREAM, 0)         = 45
fcntl(45, F_GETFD)                      = 0
fcntl(45, F_SETFD, FD_CLOEXEC)          = 0
bind(45, {sa_family=AF_UNIX, sun_path="/tmp/.org.chromium.Chromium.EyhBUK/SS"}, 110) = 0
listen(45, 5)                           = 0
epoll_ctl(19, EPOLL_CTL_ADD, 22, {events=EPOLLIN, data={u32=22, u64=22}}) = 0
epoll_ctl(19, EPOLL_CTL_ADD, 24, {events=EPOLLIN, data={u32=24, u64=24}}) = 0
epoll_wait(19, [{events=EPOLLIN, data={u32=24, u64=24}}], 1024, 0) = 1
read(24, "\1\0\0\0\0\0\0\0", 1024)      = 8
epoll_wait(19, [], 1024, 0)             = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0xfffffffd505476a6} ---
```
