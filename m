From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 09 Nov 2023 12:39:11 +0000
Message-ID: <256230.rc1387944200@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1387818952@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1387818952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1387944200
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

Oh, that's a very interesting question, I'll have to think about this. But I'm inclined to think this isn't a blocker, because do we even run tests non-native builds at this point? We disable checkPhases for python packages, and I'm not sure there's any automation in place to pick up the passthru tests from cross instantiations.

Pondering at the question though:

1. The semantics of the feature is that it asks for cuda devices to be available during the build, and driver usable on the build platform
2. If we instantiate `import nixpkgs { system = "aarch64-linux"; crossSystem = "x86_64-linux"; }` (I find the opposite direction more likely?) and try to access `blender.cudaAvailable`, we want
   1. `blender`'s `buildPlatform` to be `aarch64-linux` and `x86_64-linux` the `hostPlatform`
   2. `cudaAvailable`'s `buildPlatform` to be `x86_64-linux`
3. Then Nix will happily build `blender` on the `aarch64-linux`, and ask for a `x86_64-linux` remote builder for `cudaAvailable`. Or refuse to build if one's not available
