From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-graphics-compiler is not being fetched from the cache and the compilation fails
Date: Tue, 03 May 2022 14:47:04 +0000
Message-ID: <169729.c1116187548@nixpkgs.nixlore.dev>
In-Reply-To: <169729@nixpkgs.nixlore.dev>
References: <169729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169729#issuecomment-1116187548
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far `intel-graphics-compiler` is building, but the depender `intel-compute-runtime` is failing to build its test suite, because of probably? `spirv-tools` is linked statically into `spirv-llvm-translator`, a dependee of `intel-graphics-runtime`.

Which probably leads to `libLLVM` being statically present and hence causing this segfault?

See also
https://github.com/KhronosGroup/SPIRV-Tools/issues/3626
https://github.com/KhronosGroup/SPIRV-Tools/issues/3909
