From: "nigelgbanks" <nigelgbanks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify cannot add local file
Date: Mon, 24 Jan 2022 19:03:21 +0000
Message-ID: <120070.c1020440773@nixpkgs.nixlore.dev>
In-Reply-To: <120070@nixpkgs.nixlore.dev>
References: <120070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120070#issuecomment-1020440773
X-GitHub-Login: nigelgbanks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tail end of strace.

```
openat(AT_FDCWD, "/run/current-system/sw/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/var/nix/profiles/default/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/profiles/per-user/nbanks/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/nbanks/.nix-profile/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/gwywia8kbi42na7zhxbjrxaa7ymrid00-desktops/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/nbanks/.local/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
futex(0x7f72dbe4cfc8, FUTEX_WAKE_PRIVATE, 2147483647) = 0
getpeername(2, 0x7fffa8815b10, [128])   = -1 ENOTSOCK (Socket operation on non-socket)
futex(0x7f72dbe4cfc8, FUTEX_WAKE_PRIVATE, 2147483647) = 0
ioctl(2, TCGETS, {B38400 opost isig icanon echo ...}) = 0
getpid()                                = 2197639
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=3648, ...}, 0) = 0
write(2, "\n(.spotify-wrapped:2197639): GLi"..., 131
(.spotify-wrapped:2197639): GLib-GIO-ERROR **: 19:01:39.012: No GSettings schemas are installed on the system
) = 131
--- SIGTRAP {si_signo=SIGTRAP, si_code=SI_KERNEL} ---
+++ killed by SIGTRAP (core dumped) +++
fish: Job 1, 'strace spotify' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
