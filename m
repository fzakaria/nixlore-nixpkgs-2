From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM stdenvs with LLD outside of pkgsLLVM
Date: Tue, 26 Oct 2021 09:04:23 +0000
Message-ID: <142901.c951733800@nixpkgs.nixlore.dev>
In-Reply-To: <142901@nixpkgs.nixlore.dev>
References: <142901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142901#issuecomment-951733800
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't work with ld.bfd at all? Wow.

It does work to an extent, i. e. you can build `re2` with `libcxxStdenv`. However, things start going wrong when C++ libraries need to link against other C++ libraries with strange linker failures. The impression I've gotten is that the only way this really works is if all involved libraries are compiled using clang and linked using lld.
