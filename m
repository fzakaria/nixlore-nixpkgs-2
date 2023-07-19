From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 19 Jul 2023 18:06:10 +0000
Message-ID: <240498.rc1268466230@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266003805@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266003805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1268466230
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
> @@ -1,66 +1,175 @@
> [...]
> +{
> +  autoAddOpenGLRunpathHook,
> +  autoPatchelfHook,
> +  backendStdenv,
> +  fetchurl,
> +  lib,
> +  lndir,
> +  pkgsTargetTarget,

@samuela @SomeoneSerge 

I had found that `pkgsTargetTarget` worked while `pkgsHostTarget` did not.

I believe this is because `pkgsHostTarget` has packages which are built with a compiler which runs on `Host` (first component) and produces binaries for `Target` (second component).

Since we want to ensure we link against the `libc` that the target will be using, we need to grab a copy of the compiler/standard library which is meant to run on `Target`. That's why I use `pkgsTargetTarget` -- so the compiler/standard library we grab is meant to run on `Target` (first component).

[Using the section on bootstrapping as a reference](https://nixos.org/manual/nixpkgs/stable/#ssec-bootstrapping), by using `pkgsTargetTarget` we're effectively grabbing the compiler/standard library from the last stage.

Does that make sense? I may be interpreting this incorrectly.
