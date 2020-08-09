From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [julia] "nix-shell -p julia" produces an error
Date: Sun, 09 Aug 2020 00:04:24 +0000
Message-ID: <94975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94975
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Simply running `nix-shell -p julia` produces an error.

**To Reproduce**
```
❯ nix-shell -p julia
...
    SuiteSparse                     |      767                            767
    LibGit2/libgit2                 |      517     5     18       1       541
    LinearAlgebra/triangular        |    33194                          33194
    precompile                      |       91                             91
    SharedArrays                    |      110                            110
    stress                          |      119                            119
    FAILURE

The global RNG seed was 0xa1f7322cfdc214805216b36e4dbd78c2.

Error in testset LibGit2/libgit2:
Test Failed at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:156
  Expression: v.major == LIBGIT2_MIN_VER.major && v.minor >= LIBGIT2_MIN_VER.minor
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:759
  Got exception outside of a @test
  GitError(Code:ERROR, Class:Invalid, invalid version 0 on git_proxy_options)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] clone(::String, ::String, ::LibGit2.CloneOptions) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:459
   [3] #clone#131(::String, ::Bool, ::Ptr{Nothing}, ::Nothing, ::Dict{Symbol,Tuple{Ptr{Nothing},Any}}, ::Function, ::String, ::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:580
   [4] #clone at ./none:0 [inlined]
   [5] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:761 [inlined]
   [6] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [7] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:760 [inlined]
   [8] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [9] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:752
   [10] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [11] mktempdir(::Function) at ./file.jl:574
   [12] top-level scope at none:0
   [13] include at ./boot.jl:317 [inlined]
   [14] include_relative(::Module, ::String) at ./loading.jl:1044
   [15] include at ./sysimg.jl:29 [inlined]
   [16] include(::String) at /build/source/test/testdefs.jl:13
   [17] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [18] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [19] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [20] macro expansion at ./util.jl:289 [inlined]
   [21] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [22] top-level scope at ./none:0
   [23] eval at ./boot.jl:319 [inlined]
   [24] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [25] #runtests at ./none:0 [inlined] (repeats 2 times)
   [26] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [27] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [28] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [29] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:765
  Got exception outside of a @test
  GitError(Code:ERROR, Class:Invalid, invalid version 0 on git_proxy_options)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] clone(::String, ::String, ::LibGit2.CloneOptions) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:459
   [3] #clone#131(::String, ::Bool, ::Ptr{Nothing}, ::Nothing, ::Dict{Symbol,Tuple{Ptr{Nothing},Any}}, ::Function, ::String, ::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:580
   [4] #clone at ./none:0 [inlined]
   [5] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:767 [inlined]
   [6] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [7] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:766 [inlined]
   [8] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [9] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:752
   [10] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [11] mktempdir(::Function) at ./file.jl:574
   [12] top-level scope at none:0
   [13] include at ./boot.jl:317 [inlined]
   [14] include_relative(::Module, ::String) at ./loading.jl:1044
   [15] include at ./sysimg.jl:29 [inlined]
   [16] include(::String) at /build/source/test/testdefs.jl:13
   [17] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [18] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [19] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [20] macro expansion at ./util.jl:289 [inlined]
   [21] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [22] top-level scope at ./none:0
   [23] eval at ./boot.jl:319 [inlined]
   [24] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [25] #runtests at ./none:0 [inlined] (repeats 2 times)
   [26] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [27] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [28] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [29] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:774
  Got exception outside of a @test
  GitError(Code:ERROR, Class:Invalid, invalid version 0 on git_proxy_options)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] clone(::String, ::String, ::LibGit2.CloneOptions) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:459
   [3] #clone#131(::String, ::Bool, ::Ptr{Nothing}, ::Nothing, ::Dict{Symbol,Tuple{Ptr{Nothing},Any}}, ::Function, ::String, ::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:580
   [4] clone at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:559 [inlined]
   [5] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:775 [inlined]
   [6] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [7] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:775 [inlined]
   [8] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [9] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:752
   [10] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [11] mktempdir(::Function) at ./file.jl:574
   [12] top-level scope at none:0
   [13] include at ./boot.jl:317 [inlined]
   [14] include_relative(::Module, ::String) at ./loading.jl:1044
   [15] include at ./sysimg.jl:29 [inlined]
   [16] include(::String) at /build/source/test/testdefs.jl:13
   [17] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [18] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [19] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [20] macro expansion at ./util.jl:289 [inlined]
   [21] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [22] top-level scope at ./none:0
   [23] eval at ./boot.jl:319 [inlined]
   [24] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [25] #runtests at ./none:0 [inlined] (repeats 2 times)
   [26] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [27] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [28] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [29] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1206
  Got exception outside of a @test
  GitError(Code:ERROR, Class:Invalid, invalid version 0 on git_proxy_options)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] clone(::String, ::String, ::LibGit2.CloneOptions) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:459
   [3] #clone#131(::String, ::Bool, ::Ptr{Nothing}, ::Nothing, ::Dict{Symbol,Tuple{Ptr{Nothing},Any}}, ::Function, ::String, ::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:580
   [4] clone at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:559 [inlined]
   [5] #setup_clone_repo#54 at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1190 [inlined]
   [6] setup_clone_repo at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1190 [inlined]
   [7] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1207 [inlined]
   [8] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [9] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1207
   [10] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [11] mktempdir(::Function) at ./file.jl:574
   [12] top-level scope at none:0
   [13] include at ./boot.jl:317 [inlined]
   [14] include_relative(::Module, ::String) at ./loading.jl:1044
   [15] include at ./sysimg.jl:29 [inlined]
   [16] include(::String) at /build/source/test/testdefs.jl:13
   [17] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [18] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [19] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [20] macro expansion at ./util.jl:289 [inlined]
   [21] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [22] top-level scope at ./none:0
   [23] eval at ./boot.jl:319 [inlined]
   [24] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [25] #runtests at ./none:0 [inlined] (repeats 2 times)
   [26] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [27] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [28] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [29] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1264
  Got exception outside of a @test
  GitError(Code:ERROR, Class:Invalid, invalid version 0 on git_proxy_options)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] clone(::String, ::String, ::LibGit2.CloneOptions) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:459
   [3] #clone#131(::String, ::Bool, ::Ptr{Nothing}, ::Nothing, ::Dict{Symbol,Tuple{Ptr{Nothing},Any}}, ::Function, ::String, ::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:580
   [4] clone at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:559 [inlined]
   [5] #setup_clone_repo#54 at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1190 [inlined]
   [6] setup_clone_repo at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1190 [inlined]
   [7] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1265 [inlined]
   [8] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [9] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1265
   [10] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [11] mktempdir(::Function) at ./file.jl:574
   [12] top-level scope at none:0
   [13] include at ./boot.jl:317 [inlined]
   [14] include_relative(::Module, ::String) at ./loading.jl:1044
   [15] include at ./sysimg.jl:29 [inlined]
   [16] include(::String) at /build/source/test/testdefs.jl:13
   [17] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [18] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [19] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [20] macro expansion at ./util.jl:289 [inlined]
   [21] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [22] top-level scope at ./none:0
   [23] eval at ./boot.jl:319 [inlined]
   [24] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [25] #runtests at ./none:0 [inlined] (repeats 2 times)
   [26] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [27] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [28] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [29] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1282
  Got exception outside of a @test
  GitError(Code:ERROR, Class:Invalid, invalid version 0 on git_proxy_options)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] clone(::String, ::String, ::LibGit2.CloneOptions) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:459
   [3] #clone#131(::String, ::Bool, ::Ptr{Nothing}, ::Nothing, ::Dict{Symbol,Tuple{Ptr{Nothing},Any}}, ::Function, ::String, ::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:580
   [4] clone at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:559 [inlined]
   [5] #setup_clone_repo#54 at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1190 [inlined]
   [6] setup_clone_repo at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1190 [inlined]
   [7] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1283 [inlined]
   [8] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [9] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1283
   [10] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [11] mktempdir(::Function) at ./file.jl:574
   [12] top-level scope at none:0
   [13] include at ./boot.jl:317 [inlined]
   [14] include_relative(::Module, ::String) at ./loading.jl:1044
   [15] include at ./sysimg.jl:29 [inlined]
   [16] include(::String) at /build/source/test/testdefs.jl:13
   [17] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [18] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [19] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [20] macro expansion at ./util.jl:289 [inlined]
   [21] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [22] top-level scope at ./none:0
   [23] eval at ./boot.jl:319 [inlined]
   [24] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [25] #runtests at ./none:0 [inlined] (repeats 2 times)
   [26] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [27] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [28] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [29] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1324
  Got exception outside of a @test
  GitError(Code:ERROR, Class:Invalid, invalid version 0 on git_proxy_options)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] clone(::String, ::String, ::LibGit2.CloneOptions) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:459
   [3] #clone#131(::String, ::Bool, ::Ptr{Nothing}, ::Nothing, ::Dict{Symbol,Tuple{Ptr{Nothing},Any}}, ::Function, ::String, ::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:580
   [4] clone at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:559 [inlined]
   [5] #setup_clone_repo#54 at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1190 [inlined]
   [6] setup_clone_repo at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1190 [inlined]
   [7] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1326 [inlined]
   [8] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [9] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1325
   [10] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [11] mktempdir(::Function) at ./file.jl:574
   [12] top-level scope at none:0
   [13] include at ./boot.jl:317 [inlined]
   [14] include_relative(::Module, ::String) at ./loading.jl:1044
   [15] include at ./sysimg.jl:29 [inlined]
   [16] include(::String) at /build/source/test/testdefs.jl:13
   [17] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [18] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [19] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [20] macro expansion at ./util.jl:289 [inlined]
   [21] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [22] top-level scope at ./none:0
   [23] eval at ./boot.jl:319 [inlined]
   [24] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [25] #runtests at ./none:0 [inlined] (repeats 2 times)
   [26] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [27] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [28] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [29] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1349
  Got exception outside of a @test
  GitError(Code:ENOTFOUND, Class:OS, failed to resolve path '/build/tmpvqJ3Do/Example.Test': No such file or directory)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] LibGit2.GitRepo(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:11
   [3] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1352 [inlined]
   [4] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [5] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1351
   [6] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [7] mktempdir(::Function) at ./file.jl:574
   [8] top-level scope at none:0
   [9] include at ./boot.jl:317 [inlined]
   [10] include_relative(::Module, ::String) at ./loading.jl:1044
   [11] include at ./sysimg.jl:29 [inlined]
   [12] include(::String) at /build/source/test/testdefs.jl:13
   [13] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [14] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [15] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [16] macro expansion at ./util.jl:289 [inlined]
   [17] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [18] top-level scope at ./none:0
   [19] eval at ./boot.jl:319 [inlined]
   [20] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [21] #runtests at ./none:0 [inlined] (repeats 2 times)
   [22] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [23] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [24] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [25] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1356
  Got exception outside of a @test
  GitError(Code:ENOTFOUND, Class:OS, failed to resolve path '/build/tmpvqJ3Do/Example.Test': No such file or directory)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] LibGit2.GitRepo(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:11
   [3] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1357 [inlined]
   [4] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [5] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1357
   [6] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [7] mktempdir(::Function) at ./file.jl:574
   [8] top-level scope at none:0
   [9] include at ./boot.jl:317 [inlined]
   [10] include_relative(::Module, ::String) at ./loading.jl:1044
   [11] include at ./sysimg.jl:29 [inlined]
   [12] include(::String) at /build/source/test/testdefs.jl:13
   [13] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [14] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [15] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [16] macro expansion at ./util.jl:289 [inlined]
   [17] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [18] top-level scope at ./none:0
   [19] eval at ./boot.jl:319 [inlined]
   [20] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [21] #runtests at ./none:0 [inlined] (repeats 2 times)
   [22] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [23] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [24] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [25] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1428
  Test threw exception
  Expression: read(joinpath(test_repo, test_file), String) == read(joinpath(cache_repo, test_file), String)
  SystemError: opening file /build/tmpvqJ3Do/Example.Test/testdir/testfile: No such file or directory
  Stacktrace:
   [1] #systemerror#39(::Nothing, ::Function, ::String, ::Bool) at ./error.jl:106
   [2] systemerror at ./error.jl:106 [inlined]
   [3] #open#295(::Nothing, ::Nothing, ::Nothing, ::Nothing, ::Nothing, ::Function, ::String) at ./iostream.jl:283
   [4] open at ./iostream.jl:275 [inlined]
   [5] #open#296(::Base.Iterators.Pairs{Union{},Union{},Tuple{},NamedTuple{(),Tuple{}}}, ::Function, ::getfield(Base, Symbol("##260#261")){String}, ::String) at ./iostream.jl:367
   [6] open at ./iostream.jl:367 [inlined]
   [7] read at ./io.jl:297 [inlined]
   [8] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1428 [inlined]
   [9] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [10] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1428 [inlined]
   [11] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [12] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1427
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1431
  Got exception outside of a @test
  GitError(Code:ENOTFOUND, Class:OS, failed to resolve path '/build/tmpvqJ3Do/Example.Test': No such file or directory)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] LibGit2.GitRepo(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:11
   [3] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1432 [inlined]
   [4] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [5] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1432 [inlined]
   [6] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [7] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1427
   [8] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [9] mktempdir(::Function) at ./file.jl:574
   [10] top-level scope at none:0
   [11] include at ./boot.jl:317 [inlined]
   [12] include_relative(::Module, ::String) at ./loading.jl:1044
   [13] include at ./sysimg.jl:29 [inlined]
   [14] include(::String) at /build/source/test/testdefs.jl:13
   [15] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [16] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [17] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [18] macro expansion at ./util.jl:289 [inlined]
   [19] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [20] top-level scope at ./none:0
   [21] eval at ./boot.jl:319 [inlined]
   [22] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [23] #runtests at ./none:0 [inlined] (repeats 2 times)
   [24] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [25] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [26] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [27] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1450
  Got exception outside of a @test
  GitError(Code:ENOTFOUND, Class:OS, failed to resolve path '/build/tmpvqJ3Do/Example.Test': No such file or directory)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] LibGit2.GitRepo(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:11
   [3] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1451 [inlined]
   [4] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [5] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1451 [inlined]
   [6] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [7] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1427
   [8] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [9] mktempdir(::Function) at ./file.jl:574
   [10] top-level scope at none:0
   [11] include at ./boot.jl:317 [inlined]
   [12] include_relative(::Module, ::String) at ./loading.jl:1044
   [13] include at ./sysimg.jl:29 [inlined]
   [14] include(::String) at /build/source/test/testdefs.jl:13
   [15] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [16] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [17] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [18] macro expansion at ./util.jl:289 [inlined]
   [19] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [20] top-level scope at ./none:0
   [21] eval at ./boot.jl:319 [inlined]
   [22] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [23] #runtests at ./none:0 [inlined] (repeats 2 times)
   [24] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [25] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [26] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [27] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1491
  Got exception outside of a @test
  GitError(Code:ENOTFOUND, Class:OS, failed to resolve path '/build/tmpvqJ3Do/Example.Test': No such file or directory)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] LibGit2.GitRepo(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:11
   [3] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1492 [inlined]
   [4] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [5] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1492
   [6] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [7] mktempdir(::Function) at ./file.jl:574
   [8] top-level scope at none:0
   [9] include at ./boot.jl:317 [inlined]
   [10] include_relative(::Module, ::String) at ./loading.jl:1044
   [11] include at ./sysimg.jl:29 [inlined]
   [12] include(::String) at /build/source/test/testdefs.jl:13
   [13] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [14] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [15] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [16] macro expansion at ./util.jl:289 [inlined]
   [17] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [18] top-level scope at ./none:0
   [19] eval at ./boot.jl:319 [inlined]
   [20] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [21] #runtests at ./none:0 [inlined] (repeats 2 times)
   [22] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [23] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [24] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [25] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1565
  Got exception outside of a @test
  GitError(Code:ENOTFOUND, Class:OS, failed to resolve path '/build/tmpvqJ3Do/Example.Test': No such file or directory)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] LibGit2.GitRepo(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:11
   [3] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1567 [inlined]
   [4] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [5] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1566
   [6] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [7] mktempdir(::Function) at ./file.jl:574
   [8] top-level scope at none:0
   [9] include at ./boot.jl:317 [inlined]
   [10] include_relative(::Module, ::String) at ./loading.jl:1044
   [11] include at ./sysimg.jl:29 [inlined]
   [12] include(::String) at /build/source/test/testdefs.jl:13
   [13] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [14] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [15] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [16] macro expansion at ./util.jl:289 [inlined]
   [17] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [18] top-level scope at ./none:0
   [19] eval at ./boot.jl:319 [inlined]
   [20] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [21] #runtests at ./none:0 [inlined] (repeats 2 times)
   [22] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [23] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [24] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [25] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1610
  Got exception outside of a @test
  GitError(Code:ENOTFOUND, Class:OS, failed to resolve path '/build/tmpvqJ3Do/Example.Test': No such file or directory)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] LibGit2.GitRepo(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:11
   [3] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1611 [inlined]
   [4] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [5] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1611
   [6] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [7] mktempdir(::Function) at ./file.jl:574
   [8] top-level scope at none:0
   [9] include at ./boot.jl:317 [inlined]
   [10] include_relative(::Module, ::String) at ./loading.jl:1044
   [11] include at ./sysimg.jl:29 [inlined]
   [12] include(::String) at /build/source/test/testdefs.jl:13
   [13] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [14] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [15] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [16] macro expansion at ./util.jl:289 [inlined]
   [17] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [18] top-level scope at ./none:0
   [19] eval at ./boot.jl:319 [inlined]
   [20] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [21] #runtests at ./none:0 [inlined] (repeats 2 times)
   [22] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [23] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [24] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [25] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1667
  Got exception outside of a @test
  GitError(Code:ERROR, Class:Invalid, invalid version 0 on git_proxy_options)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] clone(::String, ::String, ::LibGit2.CloneOptions) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:459
   [3] #clone#131(::String, ::Bool, ::Ptr{Nothing}, ::Nothing, ::Dict{Symbol,Tuple{Ptr{Nothing},Any}}, ::Function, ::String, ::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:580
   [4] clone at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/LibGit2.jl:559 [inlined]
   [5] #setup_clone_repo#54 at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1190 [inlined]
   [6] setup_clone_repo at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1190 [inlined]
   [7] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1668 [inlined]
   [8] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [9] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1668
   [10] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [11] mktempdir(::Function) at ./file.jl:574
   [12] top-level scope at none:0
   [13] include at ./boot.jl:317 [inlined]
   [14] include_relative(::Module, ::String) at ./loading.jl:1044
   [15] include at ./sysimg.jl:29 [inlined]
   [16] include(::String) at /build/source/test/testdefs.jl:13
   [17] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [18] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [19] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [20] macro expansion at ./util.jl:289 [inlined]
   [21] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [22] top-level scope at ./none:0
   [23] eval at ./boot.jl:319 [inlined]
   [24] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [25] #runtests at ./none:0 [inlined] (repeats 2 times)
   [26] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [27] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [28] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [29] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1680
  Got exception outside of a @test
  GitError(Code:ENOTFOUND, Class:OS, failed to resolve path '/build/tmpvqJ3Do/Example.Test': No such file or directory)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] LibGit2.GitRepo(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:11
   [3] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1681 [inlined]
   [4] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [5] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1681
   [6] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [7] mktempdir(::Function) at ./file.jl:574
   [8] top-level scope at none:0
   [9] include at ./boot.jl:317 [inlined]
   [10] include_relative(::Module, ::String) at ./loading.jl:1044
   [11] include at ./sysimg.jl:29 [inlined]
   [12] include(::String) at /build/source/test/testdefs.jl:13
   [13] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [14] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [15] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [16] macro expansion at ./util.jl:289 [inlined]
   [17] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [18] top-level scope at ./none:0
   [19] eval at ./boot.jl:319 [inlined]
   [20] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [21] #runtests at ./none:0 [inlined] (repeats 2 times)
   [22] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [23] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [24] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [25] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Error During Test at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1708
  Got exception outside of a @test
  GitError(Code:ENOTFOUND, Class:OS, failed to resolve path '/build/tmpvqJ3Do/Example.Test': No such file or directory)
  Stacktrace:
   [1] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/error.jl:101 [inlined]
   [2] LibGit2.GitRepo(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/src/repository.jl:11
   [3] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1709 [inlined]
   [4] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [5] (::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")))(::String) at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1709
   [6] mktempdir(::getfield(Main.Test22Main_LibGit2_libgit2.LibGit2Tests, Symbol("##21#136")), ::String) at ./file.jl:576
   [7] mktempdir(::Function) at ./file.jl:574
   [8] top-level scope at none:0
   [9] include at ./boot.jl:317 [inlined]
   [10] include_relative(::Module, ::String) at ./loading.jl:1044
   [11] include at ./sysimg.jl:29 [inlined]
   [12] include(::String) at /build/source/test/testdefs.jl:13
   [13] macro expansion at /build/source/test/testdefs.jl:22 [inlined]
   [14] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Test/src/Test.jl:1083 [inlined]
   [15] macro expansion at /build/source/test/testdefs.jl:21 [inlined]
   [16] macro expansion at ./util.jl:289 [inlined]
   [17] top-level scope at /build/source/test/testdefs.jl:19 [inlined]
   [18] top-level scope at ./none:0
   [19] eval at ./boot.jl:319 [inlined]
   [20] #runtests#3(::UInt128, ::Function, ::String, ::String, ::Bool) at /build/source/test/testdefs.jl:25
   [21] #runtests at ./none:0 [inlined] (repeats 2 times)
   [22] (::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}})() at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269
   [23] run_work_thunk(::getfield(Distributed, Symbol("##112#114")){Distributed.CallMsg{:call_fetch}}, ::Bool) at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:56
   [24] macro expansion at /build/source/usr/share/julia/stdlib/v1.0/Distributed/src/process_messages.jl:269 [inlined]
   [25] (::getfield(Distributed, Symbol("##111#113")){Distributed.CallMsg{:call_fetch},Distributed.MsgHeader,Sockets.TCPSocket})() at ./task.jl:259
Error in testset LibGit2/libgit2:
Test Failed at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:1909
  Expression: !(LibGit2.use_http_path(cfg, github_cred))
Error in testset LibGit2/libgit2:
Test Failed at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:3006
  Expression: err.code == (LibGit2.Error).ECERTIFICATE
   Evaluated: ERROR::Code = -1 == ECERTIFICATE::Code = -17
Error in testset LibGit2/libgit2:
Test Failed at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:3007
  Expression: startswith(lowercase(err.msg), lowercase("The SSL certificate is invalid"))
Error in testset LibGit2/libgit2:
Test Failed at /build/source/usr/share/julia/stdlib/v1.0/LibGit2/test/libgit2.jl:3020
  Expression: lowercase(err.msg) == lowercase("invalid Content-Type: text/plain")
   Evaluated: "invalid version 0 on git_proxy_options" == "invalid content-type: text/plain"
ERROR: LoadError: Test run finished with errors
in expression starting at /build/source/test/runtests.jl:61
make[1]: *** [Makefile:22: all] Error 1
make[1]: Leaving directory '/build/source/test'
make: *** [Makefile:600: testall] Error 2
builder for '/nix/store/iv1vqgwv3ckay27qccb8mly91ddv0249-julia-1.0.4.drv' failed with exit code 2
error: build of '/nix/store/iv1vqgwv3ckay27qccb8mly91ddv0249-julia-1.0.4.drv' failed
```
**Expected behavior**
The package to build successfully.

**Screenshots**
n/a

**Additional context**
I'm running Ubuntu 20.04 with a Nix installation.

**Notify maintainers**

@raskin @rob @garrison

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-42-generic, Ubuntu, 20.04.1 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(skainswo): `"home-manager, nixpkgs-20.09pre237385.be42a66cd30"`
 - nixpkgs: `/home/skainswo/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94975
