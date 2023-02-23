From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Thu, 23 Feb 2023 08:03:31 +0000
Message-ID: <216864.c1441341143@nixpkgs.nixlore.dev>
In-Reply-To: <216864@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#issuecomment-1441341143
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! Here it is:
```

$ NIX_DEBUG_INFO_DIRS="$(nix path-info .#root.debug)/lib/debug" nix run .#root -- -l
root [0] TFile::Open("nonexistence.root")->GetName();
Error in <TFile::TFile>: file /run/media/root/data-btrfs/shamrock-shared/targets/Projects/NixOS/nixpkgs_timeshift/nonexistence.root does not exist
#0  0x00007f0ea23a89ea in wait4 () from /nix/store/lqz6hmd86viw83f9qll2ip87jhb7p1ah-glibc-2.35-224/lib/libc.so.6
#1  0x00007f0ea231a02b in do_system () from /nix/store/lqz6hmd86viw83f9qll2ip87jhb7p1ah-glibc-2.35-224/lib/libc.so.6
#2  0x00007f0ea2ae8815 in TUnixSystem::Exec (shellcmd=<optimized out>, this=0x5cd800) at /build/root-6.26.10/core/unix/src/TUnixSystem.cxx:2104
#3  TUnixSystem::StackTrace (this=0x5cd800) at /build/root-6.26.10/core/unix/src/TUnixSystem.cxx:2395
#4  0x00007f0ea0752448 in cling::MultiplexInterpreterCallbacks::PrintStackTrace (this=<optimized out>) at /build/root-6.26.10/interpreter/cling/lib/Interpreter/MultiplexInterpreterCallbacks.h:158
#5  0x00007f0ea0751cee in cling_runtime_internal_throwIfInvalidPointer (Interp=0x65f3f0, Expr=0x1d49a70, Arg=<optimized out>) at /nix/store/9pgq84sf921xh97gjj2wh7a7clrcrh4m-gcc-12.2.0/include/c++/12.2.0/bits/unique_ptr.h:191
#6  0x00007f0e9b24d083 in ?? ()
#7  0x000000009b24d000 in ?? ()
#8  0x000000000134ea28 in ?? ()
#9  0x000000000134ea30 in ?? ()
#10 0x00007f0ea0751ca0 in ?? () from /nix/store/czl2bn94lbx01a1wamvyjgns0a90a7vc-root-6.26.10/lib/libCling.so
#11 0x000000000065f3f0 in ?? ()
#12 0x00007f0ea1e27890 in ?? () at /build/root-6.26.10/io/io/src/TFile.cxx:4352 from /nix/store/czl2bn94lbx01a1wamvyjgns0a90a7vc-root-6.26.10/lib/libRIO.so
#13 0x00007ffeb30587d0 in ?? ()
#14 0x00007f0ea07be3b8 in cling::IncrementalExecutor::executeWrapper (this=<optimized out>, function=..., returnValue=returnValue
entry=0x7ffeb30587d0) at /build/root-6.26.10/interpreter/cling/lib/Interpreter/IncrementalExecutor.cpp:381
#15 0x00007f0ea0753e21 in cling::Interpreter::RunFunction (this=0x65f3f0, FD=<optimized out>, res=0x7ffeb30587d0) at /nix/store/9pgq84sf921xh97gjj2wh7a7clrcrh4m-gcc-12.2.0/include/c++/12.2.0/bits/basic_string.h:1070
#16 0x00007f0ea0757981 in cling::Interpreter::EvaluateInternal (this=0x65f3f0, input=..., CO=..., V=0x7ffeb30587d0, wrapPoint=<optimized out>) at /build/root-6.26.10/interpreter/cling/lib/Interpreter/Interpreter.cpp:1414
#17 0x00007f0ea0757bb2 in cling::Interpreter::process (this=0x65f3f0, input=..., V=V
entry=0x7ffeb30587d0, T=T
entry=0x0, disableValuePrinting=disableValuePrinting
entry=false) at /build/root-6.26.10/interpreter/cling/lib/Interpreter/Interpreter.cpp:840
#18 0x00007f0ea08021ef in cling::MetaProcessor::process (this=this
entry=0x11d3080, input_line=..., compRes=
0x7ffeb30587bc: cling::Interpreter::kSuccess, result=result
entry=0x7ffeb30587d0, disableValuePrinting=disableValuePrinting
entry=false) at /build/root-6.26.10/interpreter/cling/lib/MetaProcessor/MetaProcessor.cpp:341
#19 0x00007f0ea068c00c in HandleInterpreterException (metaProcessor=0x11d3080, input_line=0x1d438b0 "#line 1 \"ROOT_prompt_0\"\nTFile::Open(\"nonexistence.root\")->GetName();", compRes=
0x7ffeb30587bc: cling::Interpreter::kSuccess, result=0x7ffeb30587d0) at /build/root-6.26.10/core/metacling/src/TCling.cxx:2441
#20 0x00007f0ea06a6528 in TCling::ProcessLine (this=0x65e730, line=<optimized out>, error=0x7ffeb3058b7c) at /nix/store/9pgq84sf921xh97gjj2wh7a7clrcrh4m-gcc-12.2.0/include/c++/12.2.0/bits/unique_ptr.h:191
#21 0x00007f0ea2c8a586 in TRint::ProcessLineNr (this=0x624e70, filestem=0x7f0ea2c9c298 "ROOT_prompt_", line=0x1d43710 "TFile::Open(\"nonexistence.root\")->GetName();", error=0x7ffeb3058b7c) at /build/root-6.26.10/core/rint/src/TRint.cxx:792
#22 0x00007f0ea2c8a97b in TRint::HandleTermInput (this=0x624e70) at /build/root-6.26.10/core/rint/src/TRint.cxx:650
#23 0x00007f0ea2ae4c66 in TUnixSystem::CheckDescriptors (this=this
entry=0x5cd800) at /build/root-6.26.10/core/unix/src/TUnixSystem.cxx:1306
#24 0x00007f0ea2ae7f38 in TUnixSystem::DispatchOneEvent (this=0x5cd800, pendingOnly=<optimized out>) at /build/root-6.26.10/core/unix/src/TUnixSystem.cxx:1061
#25 0x00007f0ea2a082e9 in TSystem::InnerLoop (this=0x5cd800) at /build/root-6.26.10/core/base/src/TSystem.cxx:406
#26 TSystem::Run (this=0x5cd800) at /build/root-6.26.10/core/base/src/TSystem.cxx:356
#27 0x00007f0ea299de73 in TApplication::Run (this=this
entry=0x624e70, retrn=retrn
entry=false) at /build/root-6.26.10/core/base/src/TApplication.cxx:1609
#28 0x00007f0ea2c8c1d0 in TRint::Run (this=this
entry=0x624e70, retrn=retrn
entry=false) at /build/root-6.26.10/core/rint/src/TRint.cxx:501
#29 0x00000000004011bf in main (argc=<optimized out>, argv=0x7ffeb305b028) at /build/root-6.26.10/main/src/rmain.cxx:84
terminate called after throwing an instance of 'cling::InvalidDerefException'
  what():  Trying to dereference null pointer or trying to call routine taking non-null arguments
```
