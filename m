From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiofile: Don't pass '-lgcc' if using LLVM env
Date: Sat, 15 Oct 2022 15:35:06 +0000
Message-ID: <195971.rc996320930@nixpkgs.nixlore.dev>
In-Reply-To: <195971.rc995978532@nixpkgs.nixlore.dev>
References: <195971@nixpkgs.nixlore.dev> <195971.rc995978532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195971#discussion_r996320930
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audiofile/default.nix b/pkgs/development/libraries/audiofile/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    # fix build with gcc9
> -  NIX_CFLAGS_LINK = lib.optional (stdenv.system == "i686-linux") "-lgcc";
> +  NIX_CFLAGS_LINK = lib.optional (stdenv.system == "i686-linux" && !(stdenv.hostPlatform.useLLVM or false)) "-lgcc";

I am not sure with Clang only; during my tests, I used a pure LLVM toolchain so I wouldn't be sure to check only for `clang`.
