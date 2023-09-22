From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Fri, 22 Sep 2023 16:22:31 +0000
Message-ID: <252218.rc1334592888@nixpkgs.nixlore.dev>
In-Reply-To: <252218.rc1333683081@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev> <252218.rc1333683081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#discussion_r1334592888
X-GitHub-Login: ShaddyDC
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

I haven't been able to make this work. I've tried a bunch of directories with and without wildcards, but the binaries would always crash. I did get it to work with the `PXR_PLUGINPATH_NAME` runtime environment variable, but that would be rather annoying to use in practice.
