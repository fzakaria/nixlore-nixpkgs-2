From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: use stdenv libc++ on Darwin
Date: Sat, 05 Aug 2023 02:23:13 +0000
Message-ID: <245641.rc1284946533@nixpkgs.nixlore.dev>
In-Reply-To: <245641.rc1284922368@nixpkgs.nixlore.dev>
References: <245641@nixpkgs.nixlore.dev> <245641.rc1284922368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245641#discussion_r1284946533
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -24,12 +27,26 @@ let
> [...]
> +          # that can happen when a Swift application dynamically links different versions
> +          # of libc++ and libc++abi than libraries it links are using.
> +          inherit (pkgs.llvmPackages) libcxx;
> +          extraPackages = [
> +            pkgs.llvmPackages.libcxxabi
> +            # Use the compiler-rt associated with clang, but use the libc++abi from the stdenv
> +            # to avoid linking against two different versions (for the same reasons as above).
> +            (pkgs.swiftLlvmPackages.compiler-rt.override {

I dropped `pkgs` from all the llvmPackages stuff since it wasn’t necessary for that.
