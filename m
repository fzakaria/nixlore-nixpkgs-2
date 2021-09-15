From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13: Fix the build on AArch64
Date: Wed, 15 Sep 2021 11:15:04 +0000
Message-ID: <136574.c919927383@nixpkgs.nixlore.dev>
In-Reply-To: <136574@nixpkgs.nixlore.dev>
References: <136574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136574#issuecomment-919927383
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this is because libcxx and compiler-rt have different minimum compiler requirements to core LLVM. As per https://libcxx.llvm.org/#platform-and-compiler-support we need at least GCC 11 to build these, but it looks like you tried with GCC 9.3 and GCC 10.
