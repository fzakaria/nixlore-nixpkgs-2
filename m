From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Sun, 03 Apr 2022 09:21:46 +0000
Message-ID: <167016.rc841192449@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841192449
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -0,0 +1,58 @@
> [...]
> +    ];
> +    buildInputs = oldAttrs.buildInputs ++ [
> +      prev.libcublas
> +      pkgs.rdma-core
> +    ];
> +    postFixup = ''
> +      ln -s $out/lib/libcufile.so $out/lib/libcufile.so.0
> +      addOpenGLRunpath --force-rpath {$out,$lib}/lib/lib*.so

Not sure how this is supposed to work in conjunction with autopatchelfhook.
