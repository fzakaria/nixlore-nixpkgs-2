From: "abdelq" <abdelq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-settings terminated by signal SIGSEGV
Date: Tue, 03 May 2022 07:10:53 +0000
Message-ID: <171361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171361
X-GitHub-Login: abdelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nvidia-settings` tries to access `/usr/share/glvnd/egl_vendor.d` instead of `/run/opengl-driver/share/glvnd/egl_vendor.d` then crashes.

Snippet from `strace`:

```
openat(AT_FDCWD, "/etc/glvnd/egl_vendor.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 11
newfstatat(11, "", {st_mode=S_IFDIR|0755, st_size=0, ...}, AT_EMPTY_PATH) = 0
getdents64(11, 0x1cc4c40 /* 2 entries */, 32768) = 48
getdents64(11, 0x1cc4c40 /* 0 entries */, 32768) = 0
close(11)                               = 0
openat(AT_FDCWD, "/usr/share/glvnd/egl_vendor.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
futex(0x7f73b6f1f240, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7f73b1dbe544, FUTEX_WAKE_PRIVATE, 2147483647) = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x103} ---
```

A bit more digging:

This doesn't run
```
> __EGL_VENDOR_LIBRARY_DIRS=/run/opengl-driver/share/glvnd/egl_vendor.d/ nvidia-settings
```

This runs
```
> __EGL_VENDOR_LIBRARY_DIRS= nvidia-settings
```

### Steps To Reproduce

Run `nvidia-settings` on X11 (not XWayland).
Tested with version 510.60.02.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171361
