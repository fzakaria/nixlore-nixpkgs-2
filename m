From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 14 Jan 2023 11:48:02 +0000
Message-ID: <210685.rc1070254855@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1070254855
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +  # This step is required because when
> +  # a = { test = [ "a" "b" ]; }; b = { test = [ "c" "d" ]; };
> +  # (a // b).test = [ "c" "d" ];
> +  # This used to mean that if a package defined extra nativeBuildInputs, it
> +  # would override the ones for building a Julia package (Julia itself)
> +  # causing everything to fail.
> +  attrs' = builtins.removeAttrs attrs [ "nativeBuildInputs" ];

All specially handled attribute should be removed from the attrset, otherwise they are shadowed the same way as `nativeBuildInputs`
