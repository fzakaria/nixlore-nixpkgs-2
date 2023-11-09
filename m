From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 09 Nov 2023 12:40:56 +0000
Message-ID: <256230.rc1387946084@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1387818952@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1387818952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1387946084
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

Splicing aside, `pkgsHostTarget.callPackage ./test-gpu.nix { }` should do the trick
