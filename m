From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Thu, 19 Oct 2023 08:52:39 +0000
Message-ID: <256230.rc1365153275@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1362647386@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1362647386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1365153275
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

Actually, let me clarify: I made a preset with `"cuda"` because it seemed like the simplest string I could come up with. I'm wary of introducing other names or more infra around these names, because it's easy to slip down the rabbit hole. One obvious rabbit hole is that you could start making derivations that ask for `requiredSystemFeatures = let formatFeature = capabilities: (concatStringsMapSep "-or-" (x: "sm_{x}") capabilities); [ (formatFeature cudaCapabilities) ]` and deploying hosts that declare `programs.nix-required-mounts.allowedPatterns.cuda.onFeatures = map allowformatFeature (genSubsets cudaCapabilities)`
