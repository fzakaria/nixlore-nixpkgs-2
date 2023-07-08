From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ananicy-cpp: 1.0.2 -> 1.1.0
Date: Sat, 08 Jul 2023 19:29:41 +0000
Message-ID: <242331.rc1257340864@nixpkgs.nixlore.dev>
In-Reply-To: <242331.patch.0a7693d9afef@nixpkgs.nixlore.dev>
References: <242331@nixpkgs.nixlore.dev> <242331.patch.0a7693d9afef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242331#discussion_r1257340864
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ananicy-cpp/default.nix b/pkgs/misc/ananicy-cpp/default.nix

Currently broken and fails with when `-DUSE_BPF_PROC_IMPL=ON`
```
ananicy-cpp> [  4%] [clang] Building BPF object: ananicy_cpp
ananicy-cpp> clang-11: warning: argument unused during compilation: '--gcc-toolchain=/nix/store/6vwsydq4nzr1l8j7fyg5r61nknwq6w60-gcc-12.3.0' [-Wunused-command-line-argument]
ananicy-cpp> /build/source/libananicycpp_bpf/src/ananicy_cpp.bpf.c:77:5: error: A call to built-in function '__stack_chk_fail' is not supported.
ananicy-cpp> int handle_exec(struct trace_event_raw_sched_process_exec* ctx)
ananicy-cpp>     ^
ananicy-cpp> /build/source/libananicycpp_bpf/src/ananicy_cpp.bpf.c:95:5: error: A call to built-in function '__stack_chk_fail' is not supported.
ananicy-cpp> int handle_fork(struct trace_event_raw_sched_process_fork* ctx)
ananicy-cpp>     ^
ananicy-cpp> 2 errors generated.
ananicy-cpp> make[2]: *** [libananicycpp_bpf/CMakeFiles/ananicy_cpp_bpf_c.dir/build.make:78: libananicycpp_bpf/ananicy_cpp.bpf.o] Error 1
ananicy-cpp> make[1]: *** [CMakeFiles/Makefile2:125: libananicycpp_bpf/CMakeFiles/ananicy_cpp_bpf_c.dir/all] Error 2
ananicy-cpp> make: *** [Makefile:136: all] Error 2
```
when `-DUSE_BPF_PROC_IMPL=NO` then
```
ananicy-cpp> [ 11%] Linking C static library libananicy_cpp_netlink_c.a
ananicy-cpp> /nix/store/1qa12idg59nlxjjdrw4hfyxdkhfd3nrq-clang-wrapper-11.1.0/bin/ar: CMakeFiles/ananicy_cpp_netlink_c.dir/src/netlink_program_utils.c.o: plugin needed to handle lto object
ananicy-cpp> /nix/store/1qa12idg59nlxjjdrw4hfyxdkhfd3nrq-clang-wrapper-11.1.0/bin/ranlib: libananicy_cpp_netlink_c.a(netlink_program_utils.c.o): plugin needed to handle lto object
ananicy-cpp> [ 11%] Built target ananicy_cpp_netlink_c
ananicy-cpp> [ 16%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/main.cpp.o
ananicy-cpp> [ 22%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/utils.cpp.o
ananicy-cpp> [ 27%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/worker.cpp.o
ananicy-cpp> [ 33%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/utility/argument_parsing/argument.cpp.o
ananicy-cpp> [ 50%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/utility/argument_parsing/argument_parser.cpp.o
ananicy-cpp> [ 50%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/config.cpp.o
ananicy-cpp> [ 50%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/rules.cpp.o
ananicy-cpp> [ 55%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/backtrace.cpp.o
ananicy-cpp> [ 61%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/cgroups.cpp.o
ananicy-cpp> [ 66%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/priority.cpp.o
ananicy-cpp> [ 72%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/process.cpp.o
ananicy-cpp> [ 77%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/debug.cpp.o
ananicy-cpp> [ 83%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/process_info.cpp.o
ananicy-cpp> [ 88%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/systemd/service.cpp.o
ananicy-cpp> [ 94%] Building CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/singleton_process.cpp.o
ananicy-cpp> [100%] Linking CXX executable ananicy-cpp
ananicy-cpp> /nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: /build/cclyZufD.ltrans0.ltrans.o: in function `main':
ananicy-cpp> <artificial>:(.text.startup+0x2149): undefined reference to `initialize_netlink_program'
ananicy-cpp> /nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: <artificial>:(.text.startup+0x2c76): undefined reference to `destroy_netlink_program'
ananicy-cpp> /nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: /build/cclyZufD.ltrans5.ltrans.o: in function `ProcessQueue::stop()':
ananicy-cpp> <artificial>:(.text+0x2868): undefined reference to `destroy_netlink_program'
ananicy-cpp> /nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: /build/cclyZufD.ltrans5.ltrans.o: in function `handle_events(NetlinkProgram*, synchronized_queue<Process, std::allocator<Process>, true, false, false>*, std::stop_token const&)':
ananicy-cpp> <artificial>:(.text+0x7f69): undefined reference to `netlink_program_pool_message'
ananicy-cpp> /nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: <artificial>:(.text+0x802b): undefined reference to `netlink_program_get_pid'
ananicy-cpp> /nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: /build/cclyZufD.ltrans5.ltrans.o: in function `std::thread::_State_impl<std::thread::_Invoker<std::tuple<ProcessQueue::start()::{lambda(std::stop_token const&)#1}, std::stop_token> > >::_M_run() [clone .lto_priv.0]':
ananicy-cpp> <artificial>:(.text+0x8966): undefined reference to `destroy_netlink_program'
ananicy-cpp> /nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: <artificial>:(.text+0x8b09): undefined reference to `initialize_netlink_program'
ananicy-cpp> /nix/store/zsvpmlddl2i5mpzm031a99xfpn410m5b-binutils-2.40/bin/ld: <artificial>:(.text+0x8b1d): undefined reference to `destroy_netlink_program'
ananicy-cpp> collect2: error: ld returned 1 exit status
ananicy-cpp> make[2]: *** [CMakeFiles/ananicy-cpp.dir/build.make:324: ananicy-cpp] Error 1
ananicy-cpp> make[1]: *** [CMakeFiles/Makefile2:100: CMakeFiles/ananicy-cpp.dir/all] Error 2
ananicy-cpp> make: *** [Makefile:136: all] Error 2
```
