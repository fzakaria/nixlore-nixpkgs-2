From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 02 Nov 2023 01:50:27 +0000
Message-ID: <256230.rc1379495414@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1362647386@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1362647386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1379495414
X-GitHub-Login: ConnorBaker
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

I think we should model capabilities -- they're essentially features of the hardware which determine how different pieces of software should be built and whether or not they can run on the system.

I do think it's a bit out of scope of this PR though; @SomeoneSerge would you make an issue so we can track this and have a longer discussion there?
