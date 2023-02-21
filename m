From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: prune broken symlinks in `postFixup`
Date: Tue, 21 Feb 2023 23:19:47 +0000
Message-ID: <217322.rc1113668678@nixpkgs.nixlore.dev>
In-Reply-To: <217322.patch.476de5c070f4@nixpkgs.nixlore.dev>
References: <217322@nixpkgs.nixlore.dev> <217322.patch.476de5c070f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217322#discussion_r1113668678
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -229,6 +229,12 @@ stdenv.mkDerivation rec {
>      addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/*
>      addOpenGLRunpath $out/cuda_sanitizer_api/compute-sanitizer/x86/*
>      addOpenGLRunpath $out/target-linux-x64/*
> +  '' + ''
> +    # Prune broken symlinks which can cause problems with consumers of this package.

Can you please make this a Nix comment instead of a shell comment? Having these comments in the shell code means that they impact the derivation hash which means that it will cause rebuilds the next time we have to change the comment.
