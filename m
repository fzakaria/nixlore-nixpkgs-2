From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Fri, 16 Feb 2024 12:14:47 +0000
Message-ID: <260745.rc1492378224@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1492368397@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1492368397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1492378224
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -74,10 +88,27 @@ let
> [...]
> +     patches = lib.optionals cudaSupport [
> +       # nvcc doesn't recognize the "gsl" attribute namespace (microsoft/onnxruntime#13573)
> +       (fetchurl {
> +         url = "https://raw.githubusercontent.com/microsoft/onnxruntime/v${version}/cmake/patches/gsl/1064.patch";
> +         sha256 = "sha256-0kv4z68mBuwrVe7UjTBbe0k7c1EAqm80JFaHrrPm3U0=";
> +       })
> +     ];
> +   });

And although this is static content, still could `fetchpatch` to normalize the content prior to hashing (a hypothetical scenario: we later fetch a commit patch generated on the fly by github which happens to describe the same change, and with `fetchpatch` we'd have a hit; pretty unrealistic, but as a general rule why not)
