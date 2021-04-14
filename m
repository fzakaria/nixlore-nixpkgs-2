From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 14 Apr 2021 01:43:43 +0000
Message-ID: <117881.rc612880690@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#discussion_r612880690
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/patches/1.6/0001-nix-Remove-library-file-version-numbers-for-JLLs.patch b/pkgs/development/compilers/julia/patches/1.6/0001-nix-Remove-library-file-version-numbers-for-JLLs.patch
> @@ -0,0 +1,75 @@
> [...]
> + function __init__()
> +diff --git a/stdlib/MbedTLS_jll/src/MbedTLS_jll.jl b/stdlib/MbedTLS_jll/src/MbedTLS_jll.jl
> +index a7ca666b23..b84a42f4e7 100644
> +--- a/stdlib/MbedTLS_jll/src/MbedTLS_jll.jl
> ++++ b/stdlib/MbedTLS_jll/src/MbedTLS_jll.jl
> +@@ -31,9 +31,9 @@ elseif Sys.isapple()
> +     const libmbedtls = "@rpath/libmbedtls.13.dylib"
> +     const libmbedx509 = "@rpath/libmbedx509.1.dylib"

Wait, did `julia_16` really pass on macOS despite me forgetting to “correct” lines such as these in the patch? Realised this in bed last night and was expecting a build failure when I woke up, but I can not find one on OfBorg.
