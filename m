From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM stdenvs with LLD outside of pkgsLLVM
Date: Tue, 04 Apr 2023 15:11:48 +0000
Message-ID: <142901.c1496148559@nixpkgs.nixlore.dev>
In-Reply-To: <142901@nixpkgs.nixlore.dev>
References: <142901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142901#issuecomment-1496148559
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, let me resurrect this issue 😃

IMO the `llvmPackages_*` rules should **definitely** use `lld` as linker, as those using LLVM will often rely on features like LLVM bitcode linking and thinLTO, both of which are only really viable with lld. I'd expect that ~99% of users would want to use LLVM with lld, the remaining ~1% being only those developing linkers or explicitly experimenting with linkers for compatibility purposes. LLD has recently introduced a few changes (https://reviews.llvm.org/D135402) that hard-error on some buggy builds, but in those cases the downstream projects should be fixed or the linker explicitly changed only for those specific packages.

Same for `bintools`. The non-LLVM variants can't handle LLVM bitcode. E.g. if you want to use the clang offloading toolchains you **have** to use `llvm-objcopy` because the non-LLVM `objcopy` will fail.
