From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-bin: 1.8.5 -> 1.9.0
Date: Fri, 12 May 2023 13:51:13 +0000
Message-ID: <230965.c1545783357@nixpkgs.nixlore.dev>
In-Reply-To: <230965@nixpkgs.nixlore.dev>
References: <230965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230965#issuecomment-1545783357
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe not, the log looks like it's successfully loading some libraries when it's not supposed to success, maybe related to our RPATH patching.
> 
> Looking at https://github.com/JuliaLang/julia/blob/9002d1665cd849858fc3150361f5b33aacfaf688/test/compiler/codegen.jl#L688. The tests copies binaries into a temporary prefix, then remove the `libjulia-codegen.so` library to test the binaries behavior to see if it still works, however as the RPATHs were already patched to reference the installed libraries, `libjulia-codegen.so` could still be found and the expected failures just cannot be reproduced. I think this is a false positive, we may simply disable that particular test.

Indeed, skipping the test leads to a successful build. Do you see anything else to do ?
