From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, clang-tools: move libcxx before cflags
Date: Fri, 02 Sep 2022 01:15:49 +0000
Message-ID: <185569.c1234959249@nixpkgs.nixlore.dev>
In-Reply-To: <185569@nixpkgs.nixlore.dev>
References: <185569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185569#issuecomment-1234959249
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had time today to revisit this issue. **TLDR:** I _think_ the right thing to do is close this and pursue a different approach.

Today, `cc-wrapper` by default will add `libstdc++`/`libc++` and `libc` together to the include search path in the right order. I think this is supposed to mimic how a non-nixpkgs `gcc` or `clang` normally finds these libraries in standard system directories.

Within nixpkgs, dependencies are added to the include path using `-isystem` (maybe through `cc-wrapper`'s setup hook?). [This means](https://gcc.gnu.org/onlinedocs/gcc/Directory-Options.html) that they will be found _before_ the standard system directories. Current code emulates this by adding `libcstdc++`/`libc++` to the include path as the very last `-isystem` entry, which I don't think should change.

Now, #161561 adds an explicit dependency on `libc`, which is added to the include path using `-isystem`. This in turn breaks an assumption that `libc` must come after `libstdc++`/`libc++`.

I happen to like explicit dependencies, including on standard libraries, but I think the assumption is that the C and C++ standard libraries are provided implicitly unless the build takes over including both in the right order, for which packages are not set up. My current thinking is that it would be better to bring back #161561 by just removing `xdc` and relying on `cc-wrapper` to provide `Libsystem` implicitly. What does everyone else think?
