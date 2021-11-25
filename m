From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_13.libcxx: fix darwin build
Date: Thu, 25 Nov 2021 11:21:01 +0000
Message-ID: <147289.rc756801124@nixpkgs.nixlore.dev>
In-Reply-To: <147289.rc756794210@nixpkgs.nixlore.dev>
References: <147289@nixpkgs.nixlore.dev> <147289.rc756794210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147289#discussion_r756801124
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/libcxx/default.nix b/pkgs/development/compilers/llvm/13/libcxx/default.nix
> @@ -24,15 +32,29 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  # At this point, cxxabi headers would be installed in the dev output, which
> +  # prevents moveToOutput from doing its job later in the build process.
> +  postInstall = lib.optionalString (!isCxxHeaders) ''
> +    mv "$dev/include/c++/v1/"* "$out/include/c++/v1/"
> +    pushd "$dev"
> +    rmdir -p include/c++/v1
> +    popd

I believe this would result in different behavior. I want the directories `v1`, `c++`, and `include` to be deleted in order while making sure that each of those directories are completely empty before deletion. The suggested change would also attempt to delete each path component in `$dev` too.
