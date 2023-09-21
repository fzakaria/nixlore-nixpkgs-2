From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Thu, 21 Sep 2023 23:10:39 +0000
Message-ID: <252218.rc1333683081@nixpkgs.nixlore.dev>
In-Reply-To: <252218.patch.7f9a51dae796@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev> <252218.patch.7f9a51dae796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#discussion_r1333683081
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    "-DPXR_BUILD_EMBREE_PLUGIN=ON"
> +    "-DPXR_BUILD_ALEMBIC_PLUGIN=ON"
> +    # TODO: Package MaterialX
> +    # "-DPXR_ENABLE_MATERIALX_SUPPORT=ON"
> +    "-DPXR_ENABLE_OSL_SUPPORT=ON"
> +    "-DPXR_BUILD_DRACO_PLUGIN=ON"
> +    "-DPXR_BUILD_MONOLITHIC=ON" # Seems to be commonly linked to monolithically
> +  ];

Perhaps something like this would work?
```suggestion
    "-DPXR_INSTALL_LOCATION=${placeholder "out"}/share/openusd/"
  ];
```
