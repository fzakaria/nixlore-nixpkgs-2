From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 02:21:17 +0000
Message-ID: <240498.rc1266103667@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266003805@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266003805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1266103667
X-GitHub-Login: SomeoneSerge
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

I thought this should be `pkgsHostTarget` (=plain `pkgs`), btw.

E.g. you're on a x86_64 device and you want to produce a library (e.g. libstdc++) to be run an aarch64 host:

```
❯ # Where the derivation is built
❯ nix eval nixpkgs#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.buildPlatform.system
"x86_64-linux"
❯ # Where the final executable is to be run
❯ nix eval nixpkgs#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.hostPlatform.system
"aarch64-linux"
```

`nixpkgs#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.pkgsTargetTarget` looks empty to me o_0
