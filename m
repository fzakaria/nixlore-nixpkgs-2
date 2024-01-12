From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Fri, 12 Jan 2024 16:29:51 +0000
Message-ID: <260745.rc1450676852@nixpkgs.nixlore.dev>
In-Reply-To: <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.patch.5902d04c3890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1450676852
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -98,26 +117,44 @@ stdenv.mkDerivation rec {
> [...]
> +    (microsoft-gsl.overrideAttrs (oa: {
> +      patches = lib.optionals cudaSupport [
> +        # nvcc doesn't recognize the "gsl" attribute namespace (microsoft/onnxruntime#13573)
> +        (fetchurl {
> +          url = "https://raw.githubusercontent.com/microsoft/onnxruntime/v${version}/cmake/patches/gsl/1064.patch";
> +          sha256 = "sha256-0kv4z68mBuwrVe7UjTBbe0k7c1EAqm80JFaHrrPm3U0=";
> +        })
> +      ];

I would prefer for this to be in the let block
