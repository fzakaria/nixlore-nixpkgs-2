From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Tue, 08 Aug 2023 17:02:12 +0000
Message-ID: <246577.rc1287418281@nixpkgs.nixlore.dev>
In-Reply-To: <246577.patch.6ba1b5b0b3e5@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.patch.6ba1b5b0b3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1287418281
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/libunwind/default.nix b/pkgs/development/compilers/llvm/16/libunwind/default.nix
> @@ -40,6 +40,11 @@ stdenv.mkDerivation rec {
>      cd ../runtimes
>    '';
>  
> +  postInstall = lib.optionalString (enableShared) ''
> +    # libcxxabi wants to link to libunwind_shared.so (?).
> +    ln -s $out/lib/libunwind.so $out/lib/libunwind_shared.so
> +  '';
> +

I didn’t think this would really affect Darwin since it uses Apple’s implementation of libunwind, but then I noticed recently that Apple dropped their implementation in favor of shipping the one from LLVM (since macOS 11). Making this conditional would allow nixpkgs to also use LLVM’s libunwind on Darwin in the future.
