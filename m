From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-graphics-compiler is not being fetched from the cache and the compilation fails
Date: Tue, 03 May 2022 18:58:20 +0000
Message-ID: <169729.c1116453890@nixpkgs.nixlore.dev>
In-Reply-To: <169729@nixpkgs.nixlore.dev>
References: <169729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169729#issuecomment-1116453890
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now this https://github.com/calbrecht/f4s-fixups/blob/main/flake.nix#L22-L225 builds and `clinfo` does not segfault any longer.

I gues the main trick was to add `-DBUILD_SHARED_LIBS=YES` to `spirv-llvm-translator`s `cmakeFlags` to make it compile a shared `libLLVMSPIRVLib.so` instead of the static `libLLVMSPIRVLib.a`.

It seems like the static `libLLVMSPIRVLib.a` led to the segfault by including libLLVM statically into the build and when calling functions of libLLVM it got confused about its split personality? i don't know.
