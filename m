From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cc-wrapper` does not pass `-stdlib=libc++` as part of `cxxflags`
Date: Thu, 06 Nov 2025 15:20:20 +0000
Message-ID: <191152.c3497775979@nixpkgs.nixlore.dev>
In-Reply-To: <191152@nixpkgs.nixlore.dev>
References: <191152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191152#issuecomment-3497775979
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-nostdlibinc` flag makes the kernel fail to compile: #368850. As `-nostdlibinc` is a subset of `-nostdinc`, the former should not be added when the latter is set to remove the unused flag warning. I was trying to understand why `-nostdlibinc` is passed in the first place and stumbled upon this discussion.

I also think it might be better to remove `-nostdlibinc` altogether:
* For platforms that bring their own standard libraries such as Darwin, Android and ROCm, `-nostdlibinc` prevents Clang from using the platform standard library which is bad.

  > on Darwin it’d only pick up Homebrew‐installed stuff in `/usr/local/include`, which I believe would still require `SDKROOT` to be unusually unset

  From the code below, it seems like `<sysroot>/usr/local/include` is used, where `<sysroot>` defaults to the value of the `isysroot` flag which defaults to the value of `SDKROOT`.

  https://github.com/llvm/llvm-project/blob/277bd096890f04979e44c09ffa020e35bf35e06a/clang/lib/Driver/ToolChains/Darwin.cpp#L2649-L2654

  If this is right, then the only risk of non-Nixpkgs headers is indeed when the user sets their own `SDKROOT`, but in that case they probably _do_ want the non-Nixpkgs headers.
* For platforms that have their own standard libraries such as NixOS and non-NixOS Linux, `-nostdlibinc` makes it so Clang doesn't look inside `/usr/include` and `/usr/local/include`.

  I feel like, whether on NixOS or not, if the user has stuff in `/usr/include` or `/usr/local/include`, then they probably expect the compiler to use it.

  In the case of a development shell with a C library, the include directories for C libraries are added with `-isystem` so they take priority over `/usr/include` and `/usr/local/include`, which I think is what the user would expect.

The first commit that introduced `-nostdlibinc` is 507d65d7d4f195ecd5b08ee5d24f6e96924f7b1c.
