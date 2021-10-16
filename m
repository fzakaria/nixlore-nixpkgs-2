From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM: cross compiled package set using llvm compilers
Date: Sat, 16 Oct 2021 17:42:30 +0000
Message-ID: <121323.c944964922@nixpkgs.nixlore.dev>
In-Reply-To: <121323@nixpkgs.nixlore.dev>
References: <121323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121323#issuecomment-944964922
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It respects the default LLVM version and thus overlays, just do `import <nixpkgs> { overlays = [ (self: super: { llvmPackages = self.llvmPackages_13; }) ]; }` and you're golden.

Also note that `pkgsLLVM.stdenv` is different from the overridden stdenvs like `gcc*Stdenv` and `llvmPackages*.stdenv` since it bootstrap a completely independent cross `stdenv` instead of swapping out the compiler of whatever is the current package set's `stdenv`. It is thus closer to `pkgsCross.aarch64-multiplatform.stdenv` than to `gcc11Stdenv`.
