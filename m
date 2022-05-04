From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Wed, 04 May 2022 20:08:27 +0000
Message-ID: <171418.rc865302099@nixpkgs.nixlore.dev>
In-Reply-To: <171418.rc864793189@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev> <171418.rc864793189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#discussion_r865302099
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -17,6 +17,7 @@
>  , isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
>  , buildPackages ? {}
>  , libcxx ? null
> +, isCompilerRT ? false

No, you can use this with `llvmPackages.tools.clangUseLLVM` etc.

Probably there is a better system. e.g. something like `compiler-rt` is perhaps plausibly an attribute of the platform (if it's required to be consistent across libraries and executables being linked together) whereas something like the linker really isn't (at least on platforms where there are multiple interchangeable linkers). But I'd prefer to separate out these improvements to how these are handled from the functional addition in this PR, unless there's a better current alternative.
