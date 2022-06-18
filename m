From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packagekit service crashes in nixos-22.05
Date: Sat, 18 Jun 2022 17:31:32 +0000
Message-ID: <178163.c1159520482@nixpkgs.nixlore.dev>
In-Reply-To: <178163@nixpkgs.nixlore.dev>
References: <178163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178163#issuecomment-1159520482
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a backtrace:
```
$ sudo gdb --args /nix/store/n53bvf4bxf2ivl5pfp2kalfysj7fgmp8-packagekit-1.2.5.1pre/libexec/packagekitd -v
...
19:23:12        PackageKit          install cmdline now PackageKit: get-updates
19:23:12        PackageKit          setting role for /12_cecedaec to get-updates
[New Thread 0x7fffc0729640 (LWP 58007)]
terminate called after throwing an instance of 'std::bad_variant_access'
  what():  std::get: wrong index for variant

Thread 8 "PK-Backend" received signal SIGABRT, Aborted.
[Switching to Thread 0x7fffc0729640 (LWP 58007)]
0x00007ffff7806c1f in __pthread_kill_implementation () from /nix/store/f6kvkdzp6qfjm6h94d0jgfvm4r06xcaq-glibc-2.34-210/lib/libc.so.6
(gdb)
(gdb) bt
#0  0x00007ffff7806c1f in __pthread_kill_implementation () from /nix/store/f6kvkdzp6qfjm6h94d0jgfvm4r06xcaq-glibc-2.34-210/lib/libc.so.6
#1  0x00007ffff77bc042 in raise () from /nix/store/f6kvkdzp6qfjm6h94d0jgfvm4r06xcaq-glibc-2.34-210/lib/libc.so.6
#2  0x00007ffff77a749c in abort () from /nix/store/f6kvkdzp6qfjm6h94d0jgfvm4r06xcaq-glibc-2.34-210/lib/libc.so.6
#3  0x00007fffdb6de87a in ?? () from /nix/store/1lwymdi3j7xsjvmjngpw12sxdlp2h6jx-gcc-11.3.0-lib/lib/libstdc++.so.6
#4  0x00007fffdb6e9eaa in ?? () from /nix/store/1lwymdi3j7xsjvmjngpw12sxdlp2h6jx-gcc-11.3.0-lib/lib/libstdc++.so.6
#5  0x00007fffdb6e9f15 in std::terminate() () from /nix/store/1lwymdi3j7xsjvmjngpw12sxdlp2h6jx-gcc-11.3.0-lib/lib/libstdc++.so.6
#6  0x00007fffdb6ea168 in __cxa_throw () from /nix/store/1lwymdi3j7xsjvmjngpw12sxdlp2h6jx-gcc-11.3.0-lib/lib/libstdc++.so.6
#7  0x00007fffe8330769 in std::__throw_bad_variant_access (__what=__what@entry=0x7fffe8356020 "std::get: wrong index for variant")
    at /nix/store/lfbhrvk2l5xq1qljlkmb5n0ayx8rydaz-gcc-11.3.0/include/c++/11.3.0/variant:1331
#8  0x00007fffe833078a in std::__throw_bad_variant_access (__valueless=<optimized out>) at /nix/store/lfbhrvk2l5xq1qljlkmb5n0ayx8rydaz-gcc-11.3.0/include/c++/11.3.0/variant:1339
#9  0x00007fffe832e1a2 in std::get<0ul, nix::ref<nix::eval_cache::AttrCursor>, nix::Suggestions> (__v=std::variant<nix::ref<nix::eval_cache::AttrCursor>, nix::Suggestions> [index 1] = {...})
    at /nix/store/lfbhrvk2l5xq1qljlkmb5n0ayx8rydaz-gcc-11.3.0/include/c++/11.3.0/variant:1715
#10 std::get<nix::ref<nix::eval_cache::AttrCursor>, nix::ref<nix::eval_cache::AttrCursor>, nix::Suggestions> (__v=std::variant<nix::ref<nix::eval_cache::AttrCursor>, nix::Suggestions> [index 1] = {...})
    at /nix/store/lfbhrvk2l5xq1qljlkmb5n0ayx8rydaz-gcc-11.3.0/include/c++/11.3.0/variant:1139
#11 nix::OrSuggestions<nix::ref<nix::eval_cache::AttrCursor> >::operator* (this=0x7fffc0728a90) at /nix/store/rh6v5a06l1i5vvbf5sdggxlkh0761rlx-nix-2.8.1-dev/include/nix/suggestions.hh:61
#12 nix_get_updates_thread (job=0x57a420, params=<optimized out>, p=<optimized out>) at ../backends/nix/pk-backend-nix.cc:703
#13 0x0000000000425235 in pk_backend_job_thread_setup (thread_data=0x583dd0) at ../src/pk-backend-job.c:724
#14 0x00007ffff7ea263d in g_thread_proxy () from /nix/store/nkmc0d5rchv8a4cn79c8p8vx72g7skf0-glib-2.72.2/lib/libglib-2.0.so.0
#15 0x00007ffff7804ff2 in start_thread () from /nix/store/f6kvkdzp6qfjm6h94d0jgfvm4r06xcaq-glibc-2.34-210/lib/libc.so.6
#16 0x00007ffff7887bfc in clone3 () from /nix/store/f6kvkdzp6qfjm6h94d0jgfvm4r06xcaq-glibc-2.34-210/lib/libc.so.6
(gdb)
```
The binary was customized with nixpkgs `enableDebugging` helper and to trigger the issue it helps to open `GNOME Software` and navigate a bit.
