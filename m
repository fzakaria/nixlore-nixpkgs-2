From: "khuey" <khuey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve support for the rr debugger in nixos containers
Date: Mon, 05 Oct 2020 15:12:48 +0000
Message-ID: <99535.c703697328@nixpkgs.nixlore.dev>
In-Reply-To: <99535@nixpkgs.nixlore.dev>
References: <99535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99535#issuecomment-703697328
X-GitHub-Login: khuey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see why it would be confusing, but the section about seccomp in the rr technical report is largely irrelevant here. rr has two recording modes, with and without "syscall buffering" (the default and what you get with `record -n`, respectively). Without syscall buffering, rr relies entirely on ptrace to observe the behavior of the tracee process (tree). With syscall buffering, rr uses a library (librrpreload.so) inserted into the tracee process (tree) via LD_PRELOAD to observe certain common and fast syscalls in process without switching to the rr tracer process, and falls back on ptrace to observe other complex, slow, uncommon, etc syscalls. A seccomp filter is installed by rr on the tracee process (tree) to choose which syscalls trigger ptrace traps and which are handled in process. This is what the seccomp section of the rr technical report is about.

librrpreload needs to communicate with the rr tracer process sometimes. To do this, because rr is already observing the tracee process (tree) via ptrace, librrpreload simply makes syscalls with special private syscall numbers. The rr tracer sees these syscalls before the kernel attempts to act on them (and realizes they don't exist and returns ENOSYS) and handles them appropriately. If a seccomp filter is installed by a third party (such as nixos, docker, etc) on *rr* (really rr's tracees, but distinguishing between rr itself and the tracee process (tree) would be difficult to impossible) and it is does not allow these private syscalls to proceed then syscall buffering will not work. This is what you ran into in the issue in the rr repository we worked through before.

In practice that means any external seccomp filter applied to rr and its tracees needs to be default-allow or explicitly allow the private syscall range we use (which is currently 1000-1009). We have not previously attempted to catalog the full list of syscalls required for rr because a number of the syscalls we use are forbidden by every sandboxing seccomp filter I've ever seen (including ptrace, seccomp, and process_vm_writev) and because rr is a debugging tool so simply disabling a seccomp filter is usually the easiest course of action (as you've seen, this is our recommended approach for docker).

However apparently systemd-nspawn doesn't allow that so here we are.
