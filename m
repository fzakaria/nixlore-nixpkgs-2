From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 12:27:37 +0000
Message-ID: <168748.rc851243500@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851118025@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851118025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851243500
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -17,44 +22,48 @@
> [...]
> +  ];
> +
> +  # Used by autoPatchelfHook
> +  buildInputs = builtins.map lib.getLib [
> +    cc.cc # libstdc++
> +    libcublas
> +    zlib
> +  ];

@FRidh were you meaning to backport the zlib fix? Or is it that you want to keep the function's interface compatible with hypothetical out-of-tree overrides?
