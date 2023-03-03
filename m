From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 02:52:56 +0000
Message-ID: <218265.rc1123977358@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123977358
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
> @@ -39,12 +60,12 @@ in (lib.filterAttrs (attr: _: (prev ? "${attr}")) {
> [...]
> +        then [ pkgs.qt5.wrapQtAppsHook ]
> +        else [ pkgs.qt6.wrapQtAppsHook ]);
>      buildInputs = oldAttrs.buildInputs
>      ++ (if (lib.versionOlder prev.nsight_compute.version "2022.2.0")
> -       then [ pkgs.qt5.qtwebview ]
> -       else [ pkgs.qt6.qtwebview ]);
> +        then [ pkgs.qt5.qtwebview ]
> +        else [ pkgs.qt6.qtwebview ]);

these are just formatting?
