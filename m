From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.llvmPackages.libcxxStdenv does not produce static c++ binaries
Date: Fri, 03 Nov 2023 21:53:33 +0000
Message-ID: <111010.c1793146377@nixpkgs.nixlore.dev>
In-Reply-To: <111010@nixpkgs.nixlore.dev>
References: <111010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111010#issuecomment-1793146377
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pwaller was this fixed by #253116 ?

@Artturin I think it should be. I just tried to build the example but I hit https://github.com/NixOS/nixpkgs/issues/177129 in the build of libcxxabi-static-x86_64-unknown-linux-musl, during the configure step to check the compiler is working.

That is, that clang specifies gcc_eh to link, when it shouldn't, but this doesn't exist in a static-target gcc build. This is a clang issue, but clang doesn't have a way to know it shouldn't try to link gcc_eh. A workaround is to create an empty gcc_eh.

For libcxxabi, it could be worked around via CMAKE_C_COMPILER_WORKS, but I think a more general solution is needed. Perhaps to provide an empty gcc_eh in static builds so that clang's linker driver can function.
