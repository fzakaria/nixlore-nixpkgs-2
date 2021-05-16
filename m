From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: harden systemd units
Date: Sun, 16 May 2021 16:48:47 +0000
Message-ID: <123258.rc633112181@nixpkgs.nixlore.dev>
In-Reply-To: <123258.rc633110941@nixpkgs.nixlore.dev>
References: <123258@nixpkgs.nixlore.dev> <123258.rc633110941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123258#discussion_r633112181
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -21,15 +21,41 @@ let
> [...]
> +      "AF_INET"
> +      "AF_INET6"
> +    ];
> +    RestrictNamespaces = true;
> +    RestrictRealtime = true;
> +    RestrictSUIDSGID = true;
> +    SystemCallArchitectures = "native";
> +    SystemCallFilter = "@system-service ~@resources ~@ipc ~@keyring ~@resources ~@setuid";

> Is it intentional to have ~@resources there twice?

Indeed unintentional, thanks for spotting this.

> Also how does this affect a call to systemctl (for example to restart another service as configured in security.acme.certs.<cert>.postRun)?

This is what is in `@resources`, so I think not at all.
```
❯ systemd-analyze syscall-filter @resources
@resources
    # Alter resource settings
    ioprio_set
    mbind
    migrate_pages
    move_pages
    nice
    sched_setaffinity
    sched_setattr
    sched_setparam
    sched_setscheduler
    set_mempolicy
    setpriority
    setrlimit
```
Unless you meant the syscall filter in general. I think `@default`, which is part of `@system-service` takes care of that:
```
❯ systemd-analyze syscall-filter @default
@default
    # System calls that are always permitted
    brk
    cacheflush
    clock_getres
    clock_getres_time64
    clock_gettime
    clock_gettime64
    clock_nanosleep
    clock_nanosleep_time64
    execve
    exit
    exit_group
    futex
    futex_time64
    get_robust_list
    get_thread_area
    getegid
    getegid32
    geteuid
    geteuid32
    getgid
    getgid32
    getgroups
    getgroups32
    getpgid
    getpgrp
    getpid
    getppid
    getresgid
    getresgid32
    getresuid
    getresuid32
    getrlimit
    getsid
    gettid
    gettimeofday
    getuid
    getuid32
    membarrier
    mmap
    mmap2
    munmap
    nanosleep
    pause
    prlimit64
    restart_syscall
    rseq
    rt_sigreturn
    sched_yield
    set_robust_list
    set_thread_area
    set_tid_address
    set_tls
    sigreturn
    time
    ugetrlimit
```
