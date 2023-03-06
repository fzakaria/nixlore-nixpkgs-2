From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: add in a missing check dep
Date: Mon, 06 Mar 2023 07:34:31 +0000
Message-ID: <218865.rc1126034317@nixpkgs.nixlore.dev>
In-Reply-To: <218865.patch.be122fa70c1d@nixpkgs.nixlore.dev>
References: <218865@nixpkgs.nixlore.dev> <218865.patch.be122fa70c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218865#discussion_r1126034317
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/llvm/default.nix b/pkgs/development/compilers/llvm/11/llvm/default.nix
> @@ -15,6 +15,8 @@
>  , zlib
>  , buildLlvmTools
>  , debugVersion ? false
> +, doCheck ? stdenv.isLinux && (!stdenv.isx86_32) && (!stdenv.hostPlatform.isMusl) && (!stdenv.hostPlatform.isRiscV)
> +  && (stdenv.hostPlatform == stdenv.buildPlatform)

Just in case anyone else was also wondering: #211728 copies this condition (which LLVM 9 and 11 have) and disables the tests on RISC-V hosts for LLVM 12 - 14 (though not LLVM 10...); it'll have to be adjusted once this PR is merged.
