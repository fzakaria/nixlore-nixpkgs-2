From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Thu, 11 Jan 2024 17:41:42 +0000
Message-ID: <260745.rc1449198734@nixpkgs.nixlore.dev>
In-Reply-To: <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1449198734
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -74,9 +81,21 @@ let
> [...]
> +  };
> +
> +  # E.g. [ "80" "86" "90" ]
> +  cudaArchitectures = (builtins.map cudaFlags.dropDot cudaCapabilities);
> +
> +  cudaArchitecturesString = strings.concatStringsSep ";" cudaArchitectures;
>  in
> -stdenv.mkDerivation rec {

I think it's preferable to use `stdenv` or `backendStdenv` conditionally on `cudaSupport`.
