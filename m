From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm12: create fix-llvm-issue-49955.patch
Date: Thu, 06 Jan 2022 04:27:07 +0000
Message-ID: <152321.c1006275459@nixpkgs.nixlore.dev>
In-Reply-To: <152321@nixpkgs.nixlore.dev>
References: <152321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152321#issuecomment-1006275459
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be clear, we use
```
if (CMAKE_COMPILER_IS_GNUCXX)
set_source_files_properties(DwarfCompileUnit.cpp PROPERTIES
COMPILE_FLAGS -fno-strict-aliasing)
endif()
```
because
> 1). compile llvm with clang.
> 2). compile llvm with gcc-10 and above.
> 3). if compiling llvm with gcc-8 and gcc-9 make sure to compile
> DwarfCompileUnit.cpp with(-fno-strict-aliasing).

but I doubt it's 10+. I've seen with 11 or so. This comment also makes me believe its a more generic issue:

> Seeing as only GCC 10 works (by lack of proper inlining?), would you say the whole of LLVM should be compiled with -fno strict-aliasing when GCC is detected (clang already does this in its CMakeLists.txt I believe) or is there an aliasing violation that needs to be fixed in LLVM?

I'll try to build a few GHC 8.10.7 with llvm13 and head.
