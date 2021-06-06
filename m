From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use LLVM's libunwind on RISC-V
Date: Sun, 06 Jun 2021 02:46:22 +0000
Message-ID: <125753.c855327810@nixpkgs.nixlore.dev>
In-Reply-To: <125753@nixpkgs.nixlore.dev>
References: <125753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125753#issuecomment-855327810
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out that `llvmPackages_*.libunwind` does not provide the headers nor a pkg-config file. Gentoo [manually installs the headers](https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-libs/llvm-libunwind/llvm-libunwind-12.0.0.ebuild?id=c1907f9a9239d34fe031153ec3d0908399dc0cab#n123) in their package which is intended as a replacement for their normal `sys-libs/libunwind`. I have the following questions:

- Is it okay to make `llvmPackages_*.libunwind` directly available for public consumption (i.e., this PR)?
- If the answer is yes, should it install the header in the dev output? Currently in nixpkgs, the header seems to be consumed via `libunwind.src`.
- If the answer is no, is it advisable to have a top-level package `llvm-libunwind` that overrides `llvmPackages_latest.libunwind` with a hook that installs the header (and possibly add a pkg-config file)?

cc @Ericson2314 since they recently changed the related files
