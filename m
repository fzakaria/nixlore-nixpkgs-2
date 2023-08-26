From: "nathanscully" <nathanscully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Sat, 26 Aug 2023 02:58:54 +0000
Message-ID: <127902.c1694132564@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1694132564
X-GitHub-Login: nathanscully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone had any success building the recently merged in [emacs29-macport](https://github.com/NixOS/nixpkgs/blob/18324978d632ffc55ef1d928e81630c620f4f447/pkgs/applications/editors/emacs/sources.nix#L94) from #246203?
I am getting the same error as OP:
```
error: builder for '/nix/store/38g7vlx4xam4jfjbdi00bacg4l74bng1-compiler-rt-6.0.1.drv' failed with exit code 2;
       last 10 log lines:
       > [ 68%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_thread_fence.c.o
       > [ 68%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/gcc_personality_v0.c.o
       > [ 68%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfiling.c.o
       > [ 68%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clear_cache.c.o
       > [ 68%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingBuffer.c.o
       > [ 69%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingPlatformDarwin.c.o
       > [ 69%] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingWriter.c.o
       > [ 69%] Linking C static library libclang_rt.cc_kext_arm64_osx.a
       > [ 69%] Built target clang_rt.cc_kext_arm64_osx
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/38g7vlx4xam4jfjbdi00bacg4l74bng1-compiler-rt-6.0.1.drv'.
```

Like others I've enabled Homebrew and using the railwaycat formula with success. I tried to review the overlays and patches posted but as a Nix begineer its not clear how I am meant to leverage them. If someone can point me to a guide or list out some steps I'm happy to try it out. 

```
nix-info -m                                                       
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
