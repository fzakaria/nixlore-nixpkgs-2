From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building package with bazel and clang fails due to C++ headers not found
Date: Sun, 24 Sep 2023 23:01:51 +0000
Message-ID: <150655.c1732690907@nixpkgs.nixlore.dev>
In-Reply-To: <150655@nixpkgs.nixlore.dev>
References: <150655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150655#issuecomment-1732690907
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1

I've evaluated the issue with the compiler in #216047 which is pretty much a duplicate of this issue here.

https://github.com/NixOS/nixpkgs/issues/216047#issuecomment-1731927444

Indeed, the main reason is that `clang` does not behave as C++ compiler when it gets a C++ file presented. This is unlike any other Linux distribution I have seen (and also unlike the expectation `bazel` has).  So yes, making the nix-os `clang` work like compiler drivers in other operating systems, auto-detecting if it deals with C or C++ is the right solution.
