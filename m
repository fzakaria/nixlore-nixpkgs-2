From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 15:34:37 +0000
Message-ID: <218265.rc1120265227@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1119486486@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1119486486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1120265227
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
> @@ -38,13 +61,13 @@ in (lib.filterAttrs (attr: _: (prev ? "${attr}")) {
> [...]
> +    else [ pkgs.qt6.wrapQtAppsHook ]);
>      buildInputs = oldAttrs.buildInputs
> -    ++ (if (lib.versionOlder prev.nsight_compute.version "2022.2.0")
> -       then [ pkgs.qt5.qtwebview ]
> -       else [ pkgs.qt6.qtwebview ]);
> +      ++ (if (lib.versionOlder prev.nsight_compute.version "2022.2.0")
> +    then [ pkgs.qt5.qtwebview ]
> +    else [ pkgs.qt6.qtwebview ]);

yeah best to preserve the git blame I think
