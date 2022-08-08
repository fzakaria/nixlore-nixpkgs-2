From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudatoolkit: reintroduce version 11.7.0 to master
Date: Mon, 08 Aug 2022 07:56:27 +0000
Message-ID: <185557.rc939938160@nixpkgs.nixlore.dev>
In-Reply-To: <185557.rc939719650@nixpkgs.nixlore.dev>
References: <185557@nixpkgs.nixlore.dev> <185557.rc939719650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185557#discussion_r939938160
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
> @@ -37,8 +37,12 @@ in (lib.filterAttrs (attr: _: (prev ? "${attr}")) {
> [...]
> -    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.qt5.wrapQtAppsHook ];
> -    buildInputs = oldAttrs.buildInputs ++ [ pkgs.libsForQt5.qt5.qtwebview ];
> +    nativeBuildInputs = oldAttrs.nativeBuildInputs
> +      ++ lib.optionals (lib.versionOlder   prev.nsight_compute.version "2022.2.0") [ pkgs.qt5.wrapQtAppsHook ]
> +      ++ lib.optionals (lib.versionAtLeast prev.nsight_compute.version "2022.2.0") [ pkgs.qt6.wrapQtAppsHook ];
> +      buildInputs = oldAttrs.buildInputs
> +      ++ lib.optionals (lib.versionOlder   prev.nsight_compute.version "2022.2.0") [ pkgs.qt5.qtwebview ]
> +      ++ lib.optionals (lib.versionAtLeast prev.nsight_compute.version "2022.2.0") [ pkgs.qt6.qtwebview ];

Yes, maybe on another PR or do you prefer in this one?
