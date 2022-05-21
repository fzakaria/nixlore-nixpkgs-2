From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 1.2 -> 1.4
Date: Sat, 21 May 2022 21:06:34 +0000
Message-ID: <173928.c1133768465@nixpkgs.nixlore.dev>
In-Reply-To: <173928@nixpkgs.nixlore.dev>
References: <173928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173928#issuecomment-1133768465
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

both crystal_1_3 and crystal_1_4 fail to build with this error

```
crystal> Failures:
crystal>   1) Crystal::FFI::CallInterface .new sum struct
crystal>      Failure/Error: pointer_value.should eq 50
crystal>        Expected: 50
crystal>             got: 0
crystal>      # spec/compiler/ffi/ffi_spec.cr:165
crystal>   2) Crystal::Loader dynlib #load_library does not implicitly find dependencies
crystal>        cannot find -lbar (/build/cr-spec-ca56a4a7/loader/libbar.so: undefined symbol: foo) (Crystal::Loader::LoadError)
crystal>          from src/compiler/crystal/loader/unix.cr:82:54 in 'load_library'
crystal>          from spec/compiler/loader/unix_spec.cr:123:7 in '->'
crystal>          from src/spec/example.cr:45:13 in 'internal_run'
crystal>          from src/spec/example.cr:33:16 in 'run'
crystal>          from src/spec/context.cr:18:23 in 'internal_run'
crystal>          from src/spec/context.cr:337:14 in 'run'
crystal>          from src/spec/context.cr:18:23 in 'internal_run'
crystal>          from src/spec/context.cr:337:14 in 'run'
crystal>          from src/spec/context.cr:18:23 in 'internal_run'
crystal>          from src/spec/context.cr:337:14 in 'run'
crystal>          from src/spec/context.cr:18:23 in '->'
crystal>          from src/array.cr:1273:5 in 'main'
crystal>          from /nix/store/bvy2z17rzlvkx2sj7fy99ajm853yv898-glibc-2.34-210/lib/libc.so.6 in '??'
crystal>          from /nix/store/bvy2z17rzlvkx2sj7fy99ajm853yv898-glibc-2.34-210/lib/libc.so.6 in '__libc_start_main'
crystal>          from ../sysdeps/x86_64/start.S:118 in '_start'
crystal>          from ???
crystal>
crystal> Finished in 6:12 minutes
crystal> 10446 examples, 1 failures, 1 errors, 15 pending
crystal> Failed examples:
crystal> crystal spec spec/compiler/ffi/ffi_spec.cr:131 # Crystal::FFI::CallInterface .new sum struct
crystal> crystal spec spec/compiler/loader/unix_spec.cr:123 # Crystal::Loader dynlib #load_library does not implicitly find dependencies
crystal> make: *** [Makefile:108: compiler_spec] Error 1
note: keeping build directory '/comp-temp/nix-build-crystal-1.4.1.drv-6'
```
