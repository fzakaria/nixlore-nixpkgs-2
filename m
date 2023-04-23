From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: set LLVM
Date: Sun, 23 Apr 2023 10:47:27 +0000
Message-ID: <227424.c1519030986@nixpkgs.nixlore.dev>
In-Reply-To: <227424@nixpkgs.nixlore.dev>
References: <227424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227424#issuecomment-1519030986
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC chooses a range of supported LLVM versions and we have different ones per package set as a result. Since the newer GHC versions already support LLVM 14, it seems reasonable to assume that llvm-ffi doesn't keep up, so maybe pinning the version is the best course of action. Worst case is that you have to download LLVM twice when building `haskellPackages.llvm-ffi` on e.g. aarch64-linux.
