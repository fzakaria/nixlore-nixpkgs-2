From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Tue, 11 Jul 2023 06:43:13 +0000
Message-ID: <236274.rc1259258512@nixpkgs.nixlore.dev>
In-Reply-To: <236274.patch.925cfb87a335@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev> <236274.patch.925cfb87a335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#discussion_r1259258512
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensycl/default.nix b/pkgs/development/compilers/opensycl/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  # opensycl makes use of clangs internal headers. It's cmake does not successfully discover them automatically on nixos, so we supply the path manually
> +  cmakeFlags = [
> +    "-DCLANG_INCLUDE_PATH=${llvmPackages_15.libclang.dev}/include"
> +  ];
> +
> +  # one could add --hipsycl-targets='omp;hip' here, but I guess this is best left to the user

What does `--hipsycl-targets='omp;hip'` do and how would you suggest a user could add that? Btw most users probably won't find it if it is a comment in a package definition, you could set the meta.longDescription attribute and describe how a user could use this.
