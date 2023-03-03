From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 00:32:28 +0000
Message-ID: <218265.rc1123911946@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.dd2b27692e8a@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.dd2b27692e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123911946
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -117,6 +127,9 @@ stdenv.mkDerivation {
>    ];
>  
>    cmakeFlags = lists.optionals cudaSupport [
> +    "-DGPU_TARGET=${gpuTargetString}"
> +    "-DCMAKE_CUDA_ARCHITECTURES=${cudaArchitecturesString}"

Dunno. I had a bunch of "respect cudaCapabilities" commits in here already, so I threw this in too. I should probably stop increasing the PR size
