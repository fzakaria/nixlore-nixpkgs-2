From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Fri, 23 Jan 2026 18:43:24 +0000
Message-ID: <225601.rc2722417932@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2722417932
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -7,783 +7,558 @@
> [...]
> +          ProtectHome = true;
> +          PrivateDevices = true;
> +          ProtectKernelTunables = true;
> +          ProtectControlGroups = true;
> +          NoNewPrivileges = true;
> +          MemoryDenyWriteExecute = true;
> +          LockPersonality = true;
> +          SystemCallFilter = "@system-service";

```suggestion
                    # allow-list those syscalls
          # i got those with a quick strace, it might be incomplete
          # https://filippo.io/linux-syscall-table/
          SystemCallFilter = lib.concatStringsSep " " [
            "accept"
            "access"
            "arch_prctl"
            "bind"
            "brk"
            "clock_nanosleep"
            "clone3"
            "close"
            "connect"
            "epoll_create1"
            "epoll_ctl"
            "eventfd2"
            "execve"
            "exit_group"
            "fcntl"
            "fstat"
            "ftruncate"
            "futex"
            "getdents64"
            "getpid"
            "getrandom"
            "getsockname"
            "getsockopt"
            "ioctl"
            "listen"
            "lseek"
            "madvise"
            "mkdir"
            "mmap"
            "mprotect"
            "munmap"
            "newfstatat"
            "openat"
            "poll"
            "prctl"
            "pread64"
            "prlimit64"
            "read"
            "recvfrom"
            "recvmsg"
            "rseq"
            "rt_sigaction"
            "rt_sigprocmask"
            "rt_sigreturn"
            "sendmsg"
            "sendto"
            "set_robust_list"
            "set_tid_address"
            "setsockopt"
            "shutdown"
            "socket"
            "timerfd_create"
            "timerfd_settime"
            "write"
          ];
```
