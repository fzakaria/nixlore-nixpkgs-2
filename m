From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 31 Oct 2023 13:24:42 +0000
Message-ID: <256230.rc1377581869@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1362647386@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1362647386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1377581869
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

@SomeoneSerge I agree with @samuela that it would be nice to have something other than just strings, but that's what the Nix module option uses: https://github.com/NixOS/nixpkgs/blob/6e3351493def812e45c4d167e6cccf1cb81a2bd9/nixos/modules/config/nix.nix#L307-L319

As such, I'm fine with just `"cuda"` and don't feel that this is a blocker.
