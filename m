From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_13: The lapackProvider couldn't link liblapack.so
Date: Sat, 30 May 2020 08:23:56 +0000
Message-ID: <89155.c636298313@nixpkgs.nixlore.dev>
In-Reply-To: <89155@nixpkgs.nixlore.dev>
References: <89155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89155#issuecomment-636298313
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

new error output on compiling Julia's pkgs process
```
Warning: git information unavailable; versioning information limited
    JULIA usr/lib/julia/sys-o.a
Generating precompile statements...ERROR: LoadError: IOError: stream is closed or unusable
Stacktrace:
 [1] check_open at ./stream.jl:328 [inlined]
 [2] uv_write_async(::Base.TTY, ::Ptr{UInt8}, ::UInt64) at ./stream.jl:961
 [3] uv_write(::Base.TTY, ::Ptr{UInt8}, ::UInt64) at ./stream.jl:924
 [4] unsafe_write(::Base.TTY, ::Ptr{UInt8}, ::UInt64) at ./stream.jl:1007
 [5] macro expansion at ./gcutils.jl:91 [inlined]
 [6] write at ./strings/io.jl:186 [inlined]
 [7] write(::Base.TTY, ::SubString{String}, ::String) at ./io.jl:584
 [8] (::Main.anonymous.var"#2#6"{Float64,Base.DevNull})(::String, ::IOStream) at /build/source/contrib/generate_precompile.jl:120
 [9] mktemp(::Main.anonymous.var"#2#6"{Float64,Base.DevNull}, ::String) at ./file.jl:611
 [10] mktemp at ./file.jl:609 [inlined]
 [11] generate_precompile_statements() at /build/source/contrib/generate_precompile.jl:67
 [12] top-level scope at /build/source/contrib/generate_precompile.jl:177
in expression starting at /build/source/contrib/generate_precompile.jl:3
*** This error is usually fixed by running `make clean`. If the error persists, try `make cleanall`. ***
make[1]: *** [sysimage.mk:85: /build/source/usr/lib/julia/sys-o.a] Error 1
```
