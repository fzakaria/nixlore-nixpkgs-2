From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clangUseLLVM: add libunwind to lib search path (#201591)
Date: Sat, 14 Oct 2023 14:18:30 +0000
Message-ID: <220520.r1678115085@nixpkgs.nixlore.dev>
In-Reply-To: <220520@nixpkgs.nixlore.dev>
References: <220520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220520#pullrequestreview-1678115085
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the change is needed to make `nix shell nixpkgs#pkgsLLVM.stdenv.cc` be a functioning compiler.

On master prior to this patch, clangUseLLVM gives you a functioning compiler if the stdenv is used to build software, but then if you try to use the compiler outside of the stdenv it fails. The reason is that the binutils setup hook propagates libunwind (and other runtimes) into the `NIX_LDFLAGS` when you're in the stdenv because these packages are specified in `extraPackages`.

Since `-lunwind` and friends are a part of the compiler wrapper, it makes sense to me that the `-L` flags should also be a part of the wrapper, as you have done here.

Just one comment that they'll need conditionalising, I think `-L/path/to/unwind` should only be added if `-lunwind` is being added, it might be that the package won't build outside of those scenarios for example.
