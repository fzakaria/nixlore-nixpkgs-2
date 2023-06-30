From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mbuffer`: cross-compiled libgcc_s.so.1 must be built with glibc headers for pthread_cleanup_push() to work
Date: Fri, 30 Jun 2023 21:43:11 +0000
Message-ID: <213453.c1615220858@nixpkgs.nixlore.dev>
In-Reply-To: <213453@nixpkgs.nixlore.dev>
References: <213453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213453#issuecomment-1615220858
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that PR, I'm seeing this on both `aarch64-linux` (a Raspberry Pi CM4) and with QEMU on `x86_64-linux`:

```console
$ nix build .#pkgsCross.aarch64-multiplatform.mbuffer

$ echo "hello" | result/bin/mbuffer
hello
Trace/breakpoint trap (core dumped)

$ echo $?
133
```

Log from aarch64 machine:

```
Process 8391 (mbuffer) of user 1000 dumped core.

Module libgcc_s.so.1 without build-id.
Module mbuffer without build-id.
Stack trace of thread 8393:
#0  0x0000007f91cddf74 uw_init_context_1 (libgcc_s.so.1 + 0xdf74)
#1  0x0000007f91cde5e4 _Unwind_ForcedUnwind (libgcc_s.so.1 + 0xe5e4)
#2  0x0000007f952a7278 __pthread_unwind (libc.so.6 + 0x87278)
#3  0x0000007f9529f508 pthread_exit (libc.so.6 + 0x7f508)
#4  0x000000000040ab44 readBlock (mbuffer + 0xab44)
#5  0x000000000040ad5c inputThread (mbuffer + 0xad5c)
#6  0x0000007f9529e630 start_thread (libc.so.6 + 0x7e630)
#7  0x0000007f95306e9c thread_start (libc.so.6 + 0xe6e9c)

Stack trace of thread 8392:
#0  0x0000007f958d3a50 n/a (n/a + 0x0)
#1  0x0000007f958c05a4 n/a (n/a + 0x0)
#2  0x0000007f958c09f8 n/a (n/a + 0x0)
#3  0x0000007f958c11d4 n/a (n/a + 0x0)
#4  0x0000007f9534ddc4 do_dlsym (libc.so.6 + 0x12ddc4)
#5  0x0000007f958b943c n/a (n/a + 0x0)
#6  0x0000007f958b943c n/a (n/a + 0x0)
ELF object binary architecture: AARCH64
```

Log from `x86_64-linux` machine with QEMU:

```
Process 2387662 (qemu-aarch64) of user 1000 dumped core.
                                                   
Module /nix/store/gyg6zqfnx4250nkshaxsnp4x73hciwxa-mbuffer-aarch64-unknown-linux-gnu-20230301/bin/mbuffer without build-id.
Module /nix/store/ifwgjiqa6rwdw8r1y4qimmc53p79709h-aarch64-unknown-linux-gnu-stage-static-gcc-12.3.0-libgcc/lib/libgcc_s.so.1 without build-id.
Module libpcre2-8.so.0 without build-id.
Module libgcc_s.so.1 without build-id.
Module libnuma.so.1 without build-id.
Module libcapstone.so.4 without build-id.
Module libz.so.1 without build-id.
Stack trace of thread 2387664:
#0  0x00007fad663d9049 __sigsuspend (libc.so.6 + 0x39049)
#1  0x000055af21f761f0 dump_core_and_abort (qemu-aarch64 + 0x2991f0)
#2  0x000055af21f76575 handle_pending_signal (qemu-aarch64 + 0x299575)
#3  0x000055af21f78235 process_pending_signals (qemu-aarch64 + 0x29b235)
#4  0x000055af21d479fa cpu_loop (qemu-aarch64 + 0x6a9fa)
#5  0x000055af21f804a1 clone_func (qemu-aarch64 + 0x2a34a1)
#6  0x00007fad66425e24 start_thread (libc.so.6 + 0x85e24)
#7  0x00007fad664a79b0 __clone3 (libc.so.6 + 0x1079b0)

Stack trace of thread 2387663:
#0  0x00007fad6649fd8d syscall (libc.so.6 + 0xffd8d)
#1  0x000055af21fbbeda qemu_event_wait (qemu-aarch64 + 0x2deeda)
#2  0x000055af21fc3ea2 call_rcu_thread (qemu-aarch64 + 0x2e6ea2)
#3  0x000055af21fbad58 qemu_thread_start (qemu-aarch64 + 0x2ddd58)
#4  0x00007fad66425e24 start_thread (libc.so.6 + 0x85e24)
#5  0x00007fad664a79b0 __clone3 (libc.so.6 + 0x1079b0)

Stack trace of thread 2387665:
#0  0x00007fad66422a36 __futex_abstimed_wait_common (libc.so.6 + 0x82a36)
#1  0x00007fad66425228 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x85228)
#2  0x000055af21fbb86b qemu_cond_wait_impl (qemu-aarch64 + 0x2de86b)
#3  0x000055af21d459f7 cpu_exec_start (qemu-aarch64 + 0x689f7)
#4  0x000055af21d47908 cpu_loop (qemu-aarch64 + 0x6a908)
#5  0x000055af21f804a1 clone_func (qemu-aarch64 + 0x2a34a1)
#6  0x00007fad66425e24 start_thread (libc.so.6 + 0x85e24)
#7  0x00007fad664a79b0 __clone3 (libc.so.6 + 0x1079b0)

Stack trace of thread 2387662:
#0  0x000055af21d469d6 safe_syscall_base (qemu-aarch64 + 0x699d6)
#1  0x000055af21f827fd do_futex.constprop.0 (qemu-aarch64 + 0x2a57fd)
#2  0x000055af21f8cbba do_syscall1.constprop.0 (qemu-aarch64 + 0x2afbba)
#3  0x000055af21f9195e do_syscall (qemu-aarch64 + 0x2b495e)
#4  0x000055af21d479c7 cpu_loop (qemu-aarch64 + 0x6a9c7)
#5  0x000055af21d43736 main (qemu-aarch64 + 0x66736)
#6  0x00007fad663c3ace __libc_start_call_main (libc.so.6 + 0x23ace)
#7  0x00007fad663c3b89 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x23b89)
#8  0x000055af21d43e75 _start (qemu-aarch64 + 0x66e75)
ELF object binary architecture: AMD x86-64
```
