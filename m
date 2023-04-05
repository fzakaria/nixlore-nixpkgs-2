From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Wed, 05 Apr 2023 02:21:48 +0000
Message-ID: <223664.rc1157942052@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1157495499@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1157495499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157942052
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -121,8 +122,8 @@ backendStdenv.mkDerivation rec {
>      (placeholder "lib")
>      (placeholder "out")
>      "${placeholder "out"}/nvvm"
> -    # Is it not handled by autoPatchelf automatically?
> -    "${lib.getLib backendStdenv.cc.cc}/lib64"
> +    # NOTE: use the same libstdc++ as the rest of nixpkgs, not from backendStdenv
> +    "${lib.getLib stdenv.cc.cc}/lib64"

ah ok thanks for explaining... so can we get rid of `backendStdenv` entirely then? IIUC it should no longer be used after this PR?
