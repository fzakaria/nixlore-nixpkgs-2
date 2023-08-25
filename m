From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Fri, 25 Aug 2023 03:56:03 +0000
Message-ID: <240498.rc1305104024@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1304387394@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1304387394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1305104024
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -74,27 +72,49 @@ in
> [...]
> -        rm -f $out/lib64/*.a
> -      ''
> -      + ''
> +        mkdir -p "$out"
> +        mv * "$out"
> +        moveToOutput "lib64" "$lib"
> +        moveToOutput "lib" "$lib"
> +        moveToOutput "**/*.a" "$static"

Oh you're gonna love this -- `moveToOutput` operates on *all* outputs: https://github.com/NixOS/nixpkgs/blob/606c7de99fdc002154e87af16d93a43ec3381c33/pkgs/build-support/setup-hooks/multiple-outputs.sh#L105

So even if we move all the libraries to `lib`, we then move all static libraries to the static `output`.
