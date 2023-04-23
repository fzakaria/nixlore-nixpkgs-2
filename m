From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: set LLVM
Date: Sun, 23 Apr 2023 06:48:01 +0000
Message-ID: <227424.c1518966040@nixpkgs.nixlore.dev>
In-Reply-To: <227424@nixpkgs.nixlore.dev>
References: <227424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227424#issuecomment-1518966040
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Sat, 22 Apr 2023, sternenseemann wrote:

> @sternenseemann commented on this pull request.
> 
> ____________________________________________________________________________________________________
> 
> In pkgs/development/haskell-modules/configuration-common.nix:
> 
> > @@ -2621,4 +2621,6 @@ self: super: {
>    # compatability with other gi- packages.
>    # Take another look when gi-webkit2 updates as it may have become compatible with libsoup-3
>    gi-soup = assert versions.major self.gi-webkit2.version == "4"; self.gi-soup_2_4_28;
> +
> +  llvm-ffi = super.llvm-ffi.override {LLVM = pkgs.llvmPackages_13.libllvm;};
> 
> Does it more sense to use the default LLVM (i.e. self.llvmPackages.libllvm) used for the compiler
> (maybe just to reduce closure size in some cases)? Seems like llvm-ffi supports multiple versions.

I cannot promise that I always support the version that is chosen by Nix 
as default for GHC. What versions of GHC and LLVM have you chosen for the 
next NixOS release?
