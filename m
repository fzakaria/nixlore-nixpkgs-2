From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kde/gear: 21.12.3 -> 22.04.0
Date: Tue, 26 Apr 2022 00:03:35 +0000
Message-ID: <169600.rc858113699@nixpkgs.nixlore.dev>
In-Reply-To: <169600.rc858108074@nixpkgs.nixlore.dev>
References: <169600@nixpkgs.nixlore.dev> <169600.rc858108074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169600#discussion_r858113699
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kaddressbook.nix b/pkgs/applications/kde/kaddressbook.nix
> @@ -21,4 +21,7 @@ mkDerivation {
>      kdbusaddons ki18n kontactinterface kparts kpimtextedit
>      kxmlgui libkdepim libkleo mailcommon pimcommon prison qgpgme qtbase
>    ];
> +  postInstall = ''
> +    mkdir -p "$out/include/KF5"
> +  '';

I wanted to comment better on this, but didn't want to pollute more the log. Not sure if some compilation or cmake flag of kaddressbook's 22.04 release, or the gcc11 bump, but the build system (of `kdepim-addons` iirc) started erroring if some `-I`d directory don't exist. kaddressbook includes `/include/KPim` and `/include/KF5` but only the former exists, and this errors the whole build in NixOS (not in other OSs, as KF5 exists for plenty of packages there). The easiest solution was to simply create the empty directory. I thought it was easier than finding the CMakeLists with include to `substituteInplace`
