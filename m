From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 18:03:19 +0000
Message-ID: <118269.rc605848513@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.fe7b5496aa2e@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.fe7b5496aa2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605848513
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/s3backer/default.nix b/pkgs/tools/filesystems/s3backer/default.nix
> @@ -16,6 +16,11 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
>    buildInputs = [ fuse curl expat ];
>  
> +  postPatch = lib.optionalString stdenv.cc.isClang ''
> +    substituteInPlace configure.ac --replace \
> +      'AC_CHECK_DECLS(fdatasync)' ""
> +  '';
> +

`AC_CHECK_DECLS` doesn't work with clang.
