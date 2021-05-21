From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] firefox: take LLVM tools from buildStdenv
Date: Fri, 21 May 2021 11:13:29 +0000
Message-ID: <123886.c845876847@nixpkgs.nixlore.dev>
In-Reply-To: <123886@nixpkgs.nixlore.dev>
References: <123886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123886#issuecomment-845876847
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That snippet forces `clangUseLLVM` to use the llvm bintools instead of whatever `stdenv.cc.bintools` is (which usually would be GNU binutils). This ensures that `${buildStdenv.cc.bintools}/bin/ld` is a linker that actually can deal with clang's LTO.

Note that instead of `llvmPackages.llvm` in my change I could've used `llvmPackages.bintools-unwrapped`, `buildStdenv.cc.bintools.bintools` or even `buildStdenv.cc.libllvm.out`.

Since we have a common `llvmPackages` for all of those it doesn't really matter, but it may be cleaner to take the bintools from `buildStdenv` actually. Might amend this later, gonna eat first!
