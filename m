From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 15 Jun 2023 12:20:25 +0000
Message-ID: <227145.rc1230925488@nixpkgs.nixlore.dev>
In-Reply-To: <227145.rc1229552463@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.rc1229552463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1230925488
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -38,56 +38,24 @@ in
> [...]
> +    in
> +    fetchurl srcs;
> 
>    # Prebuilt wheels are dynamically linked against things that nix can't find.
>    # Run `autoPatchelfHook` to automagically fix them.
> -  nativeBuildInputs = lib.optionals cudaSupport [ autoPatchelfHook addOpenGLRunpath ];
> +  nativeBuildInputs = [ autoPatchelfHook ]
> +    ++ (lib.optionals cudaSupport [ addOpenGLRunpath ]);

Done
