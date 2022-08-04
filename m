From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Thu, 04 Aug 2022 01:02:17 +0000
Message-ID: <184395.rc937259890@nixpkgs.nixlore.dev>
In-Reply-To: <184395.rc937241246@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.rc937241246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r937259890
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -199,26 +203,24 @@ let
> [...]
>      ] ++ lib.optional (stdenv.targetPlatform.isx86_64 && stdenv.targetPlatform.isUnix) [
>        "--config=avx_posix"
>      ] ++ lib.optional cudaSupport [
>        "--config=cuda"
>      ] ++ lib.optional mklSupport [
>        "--config=mkl_open_source_only"
> +    ] ++ lib.optionals stdenv.cc.isClang [
> +      "--cxxopt=-x" "--cxxopt=c++" "--host_cxxopt=-x" "--host_cxxopt=c++"

This is due to https://github.com/NixOS/nixpkgs/issues/150655, it's a workaround that forces all files to be compiled as c++ files, I'll add a comment.
