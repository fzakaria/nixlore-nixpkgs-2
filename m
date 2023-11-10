From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Fri, 10 Nov 2023 02:23:33 +0000
Message-ID: <256230.rc1388799876@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1387818952@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1387818952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1388799876
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -225,6 +225,16 @@ stdenv.mkDerivation (finalAttrs: rec {
> [...]
>          done
>        '';
> +
> +      cudaAvailable = runCommand
> +      "blender-cuda-available"
> +      {
> +        nativeBuildInputs = [ finalAttrs.finalPackage ];
> +        requiredSystemFeatures = [ "cuda" ];

`allowedPatterns` are just data, there's nothing to build in there.

As for "defining the platform for `cudaAvailable`", isn't it exactly what we do if we `pkgs<X><Y>.callPackage`? Because that cross package set should contain its own `stdenv` with shifted build- and hostPlatforms. By the way, I was probably wrong about `pkgsHostTarget`, it should have been `pkgsTargetTarget` instead and I'm not sure if that actually works anyway:
```
❯ nix eval -f '<nixpkgs>' --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }' pkgsHostTarget.buildPlatform.system
"x86_64-linux"
❯ nix eval -f '<nixpkgs>' --arg crossSystem '{ config = "aarch64-unknown-linux-gnu"; }' pkgsTargetTarget.buildPlatform.system
error: attribute 'buildPlatform' in selection path 'pkgsTargetTarget.buildPlatform.system' not found
```
Regardless, figuring out how to make passthru tests work in cross scenarios is way out of scope for this PR, there's the entire `python3Packages` full of passthroughs which still  doesn't care about non-native builds
