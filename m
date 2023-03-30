From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix: python3Packages.tblite by fixing the fortan deps pkgconfig and adding a patch to include multicharge to meson deps
Date: Thu, 30 Mar 2023 08:53:22 +0000
Message-ID: <223883.rc1152945042@nixpkgs.nixlore.dev>
In-Reply-To: <223883.patch.da5ce0a69624@nixpkgs.nixlore.dev>
References: <223883@nixpkgs.nixlore.dev> <223883.patch.da5ce0a69624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223883#discussion_r1152945042
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/tblite/python.nix b/pkgs/development/libraries/science/chemistry/tblite/python.nix
> @@ -3,24 +3,52 @@
> [...]
> +    mstore
> +    toml-f
> +    multicharge
> +    dftd4
> +  ];
> +
> +  propagatedBuildInputs = [ tblite simple-dftd3 cffi numpy ];
> +  patches = [ ./0001-fix-multicharge-dep-needed-for-static-compilation.patch ];

Could you add a comment what the purpose of this patch is?
