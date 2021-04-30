From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Fri, 30 Apr 2021 15:27:58 +0000
Message-ID: <111487.c830174852@nixpkgs.nixlore.dev>
In-Reply-To: <111487@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#issuecomment-830174852
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer thanks. So one important distinction is that I think the breakages will be for packages that use LLVM and Clang as *libraries*, or are scrapping our tool chains for parts to assemble their own toolchain. That's basically the same small subset of packages on both platforms. Anything just using Clang via the default `stdenv` shouldn't be witnessing this stuff one way or the other.

I'll merge and then, but will be monitoring this change on hydra especially once it hits staging-next.
