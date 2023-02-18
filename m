From: "kulabun" <kulabun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zellij stopped working
Date: Sat, 18 Feb 2023 22:15:36 +0000
Message-ID: <216961.c1435780550@nixpkgs.nixlore.dev>
In-Reply-To: <216961@nixpkgs.nixlore.dev>
References: <216961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216961#issuecomment-1435780550
X-GitHub-Login: kulabun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. Here is what I see in `journalctl`:
```
Feb 18 14:11:59 desktop kernel: wasm[3974]: segfault at 7f343502cb19 ip 00007f3426291f8d sp 00007f342561e8f8 error 4 in libc>
Feb 18 14:11:59 desktop kernel: Code: 00 00 00 00 00 66 66 2e 0f 1f 84 00 00 00 00 00 66 66 2e 0f 1f 84 00 00 00 00 00 66 90>
Feb 18 14:11:59 desktop systemd[1]: Started Process Core Dump (PID 3977/UID 0).
Feb 18 14:12:02 desktop systemd-coredump[3978]: [🡕] Process 3964 (zellij) of user 1000 dumped core.
                                                           
                                                           Module linux-vdso.so.1 with build-id 40692bbca60fb501c0462e7bfdd47adda0923212
                                                           Module ld-linux-x86-64.so.2 with build-id 425d0b541792ce3617a98d1da22d8d12b2>
                                                           Module libm.so.6 with build-id 4fc4bafd0b116fa570aefe9614d2e8be14054836
                                                           Module libgcc_s.so.1 without build-id.
                                                           Module libc.so.6 with build-id fb65299612b964ce84ef5eac98cbc42e997483c9
                                                           Module zellij without build-id.
                                                           Stack trace of thread 3974:
                                                           #0  0x00007f3426291f8d __memcpy_avx_unaligned_erms (libc.so.6 + 0x159f8d)
                                                           #1  0x000055a0fe045bda n/a (zellij + 0x64abda)
                                                           #2  0x000055a0fe03ce20 n/a (zellij + 0x641e20)
                                                           #3  0x000055a0fe03e6a2 n/a (zellij + 0x6436a2)
                                                           #4  0x000055a0fe434464 n/a (zellij + 0xa39464)
                                                           #5  0x000055a0fe42fb8b n/a (zellij + 0xa34b8b)
                                                           #6  0x000055a0fe33c133 n/a (zellij + 0x941133)
                                                           #7  0x000055a0fe388f23 n/a (zellij + 0x98df23)
                                                           #8  0x000055a0fe391ff0 n/a (zellij + 0x996ff0)
                                                           #9  0x000055a0fdf60d15 n/a (zellij + 0x565d15)
                                                           #10 0x00007f34261c0e86 start_thread (libc.so.6 + 0x88e86)
                                                           #11 0x00007f3426247d30 __clone3 (libc.so.6 + 0x10fd30)
                                                           
                                                           Stack trace of thread 3964:
                                                           #0  0x00007f342623fd3d syscall (libc.so.6 + 0x107d3d)
                                                           #1  0x000055a0fdf4abe4 n/a (zellij + 0x54fbe4)
                                                           #2  0x000055a0fe2360c5 n/a (zellij + 0x83b0c5)
                                                           #3  0x000055a0fe477462 n/a (zellij + 0xa7c462)
                                                           #4  0x000055a0fe47e790 n/a (zellij + 0xa83790)
                                                           #5  0x000055a0fe1c24fb n/a (zellij + 0x7c74fb)
                                                           #6  0x000055a0fe1c3ae3 n/a (zellij + 0x7c8ae3)
                                                           #7  0x000055a0fe1c1a94 n/a (zellij + 0x7c6a94)
                                                           #8  0x00007f342616124e __libc_start_call_main (libc.so.6 + 0x2924e)
                                                           #9  0x00007f3426161309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
                                                           #10 0x000055a0fdb42375 n/a (zellij + 0x147375)
                                                           
                                                           Stack trace of thread 3967:
                                                           #0  0x00007f34262366b4 read (libc.so.6 + 0xfe6b4)
                                                           #1  0x000055a0fe395b86 n/a (zellij + 0x99ab86)
                                                           #2  0x000055a0fe285fda n/a (zellij + 0x88afda)
                                                           #3  0x000055a0fe29b2c7 n/a (zellij + 0x8a02c7)
                                                           #4  0x000055a0fe389122 n/a (zellij + 0x98e122)
                                                           #5  0x000055a0fe38c23e n/a (zellij + 0x99123e)
                                                           #6  0x000055a0fdf60d15 n/a (zellij + 0x565d15)
                                                           #7  0x00007f34261c0e86 start_thread (libc.so.6 + 0x88e86)
                                                           #8  0x00007f3426247d30 __clone3 (libc.so.6 + 0x10fd30)

                                                           Stack trace of thread 3966:
                                                           #0  0x00007f342623fd3d syscall (libc.so.6 + 0x107d3d)
                                                           #1  0x000055a0fdf4abe4 n/a (zellij + 0x54fbe4)
                                                           #2  0x000055a0fe2360c5 n/a (zellij + 0x83b0c5)
                                                           #3  0x000055a0fe477462 n/a (zellij + 0xa7c462)
                                                           #4  0x000055a0fe386d31 n/a (zellij + 0x98bd31)
                                                           #5  0x000055a0fe3a0a38 n/a (zellij + 0x9a5a38)
                                                           #6  0x000055a0fdf60d15 n/a (zellij + 0x565d15)
                                                           #7  0x00007f34261c0e86 start_thread (libc.so.6 + 0x88e86)
                                                           #8  0x00007f3426247d30 __clone3 (libc.so.6 + 0x10fd30)
                                                           
                                                           Stack trace of thread 3973:
                                                           #0  0x00007f342623fd3d syscall (libc.so.6 + 0x107d3d)
                                                           #1  0x000055a0fdf4abe4 n/a (zellij + 0x54fbe4)
                                                           #2  0x000055a0fde2c708 n/a (zellij + 0x431708)
                                                           #3  0x000055a0fde2cca7 n/a (zellij + 0x431ca7)
                                                           #4  0x000055a0fe3bce22 n/a (zellij + 0x9c1e22)
                                                           #5  0x000055a0fe38874a n/a (zellij + 0x98d74a)
                                                           #6  0x000055a0fe391502 n/a (zellij + 0x996502)
                                                           #7  0x000055a0fdf60d15 n/a (zellij + 0x565d15)
                                                           #8  0x00007f34261c0e86 start_thread (libc.so.6 + 0x88e86)
                                                           #9  0x00007f3426247d30 __clone3 (libc.so.6 + 0x10fd30)
                                                           
                                                           Stack trace of thread 3975:
                                                           #0  0x00007f342623fd3d syscall (libc.so.6 + 0x107d3d)
                                                           #1  0x000055a0fdf4abe4 n/a (zellij + 0x54fbe4)
                                                           #2  0x000055a0fde2c708 n/a (zellij + 0x431708)
                                                           #3  0x000055a0fde2cca7 n/a (zellij + 0x431ca7)
                                                           #4  0x000055a0fe385be2 n/a (zellij + 0x98abe2)
                                                           #5  0x000055a0fe3918e7 n/a (zellij + 0x9968e7)
                                                           #6  0x000055a0fdf60d15 n/a (zellij + 0x565d15)
                                                           #7  0x00007f34261c0e86 start_thread (libc.so.6 + 0x88e86)
                                                           #8  0x00007f3426247d30 __clone3 (libc.so.6 + 0x10fd30)
                                                           
                                                           Stack trace of thread 3972:
                                                           #0  0x00007f342623fd3d syscall (libc.so.6 + 0x107d3d)
                                                           #1  0x000055a0fdf4abe4 n/a (zellij + 0x54fbe4)
                                                           #2  0x000055a0fde2c708 n/a (zellij + 0x431708)
                                                           #3  0x000055a0fde2cca7 n/a (zellij + 0x431ca7)
                                                           #4  0x000055a0fe441632 n/a (zellij + 0xa46632)
                                                           #5  0x000055a0fe389d62 n/a (zellij + 0x98ed62)
                                                           #6  0x000055a0fe392550 n/a (zellij + 0x997550)
                                                           #7  0x000055a0fdf60d15 n/a (zellij + 0x565d15)
                                                           #8  0x00007f34261c0e86 start_thread (libc.so.6 + 0x88e86)
                                                           #9  0x00007f3426247d30 __clone3 (libc.so.6 + 0x10fd30)
                                                           
                                                           Stack trace of thread 3965:
                                                           #0  0x00007f3426248917 accept (libc.so.6 + 0x110917)
                                                           #1  0x000055a0fe38a3a1 n/a (zellij + 0x98f3a1)
                                                           #2  0x000055a0fe453707 n/a (zellij + 0xa58707)
                                                           #3  0x000055a0fe391c74 n/a (zellij + 0x996c74)
                                                           #4  0x000055a0fdf60d15 n/a (zellij + 0x565d15)
                                                           #5  0x00007f34261c0e86 start_thread (libc.so.6 + 0x88e86)
                                                           #6  0x00007f3426247d30 __clone3 (libc.so.6 + 0x10fd30)
                                                           ELF object binary architecture: AMD x86-64
```
