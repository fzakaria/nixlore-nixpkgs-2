From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: set LLVM
Date: Sat, 22 Apr 2023 20:28:58 +0000
Message-ID: <227424.rc1174459806@nixpkgs.nixlore.dev>
In-Reply-To: <227424.patch.57bc5c6e1837@nixpkgs.nixlore.dev>
References: <227424@nixpkgs.nixlore.dev> <227424.patch.57bc5c6e1837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227424#discussion_r1174459806
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2621,4 +2621,6 @@ self: super: {
>    # compatability with other gi- packages.
>    # Take another look when gi-webkit2 updates as it may have become compatible with libsoup-3
>    gi-soup = assert versions.major self.gi-webkit2.version == "4"; self.gi-soup_2_4_28;
> +
> +  llvm-ffi = super.llvm-ffi.override {LLVM = pkgs.llvmPackages_13.libllvm;};

Does it more sense to use the default LLVM (i.e. `self.llvmPackages.libllvm`) used for the compiler (maybe just to reduce closure size in some cases)? Seems like llvm-ffi supports multiple versions.
