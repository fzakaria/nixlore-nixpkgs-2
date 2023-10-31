From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 31 Oct 2023 17:07:49 +0000
Message-ID: <256230.rc1377916921@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1362647386@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1362647386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1377916921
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

The final value, at least for now, would still be a string, but we could define somewhere a dictionary of valid literals and have people reference them rather than write the strings directly. Could be as silly as `cudaPackages.cudaFeature = "cuda"` and `requiredSystemFeatures = [ cudaPackages.cudaFeature ]`.

We then could even extend this to `cudaFeature = f cudaFlags`
