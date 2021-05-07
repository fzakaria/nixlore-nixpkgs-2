From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gweled: unstable-2018-02-15 -> unstable-2021-02-11
Date: Fri, 07 May 2021 22:32:52 +0000
Message-ID: <122114.rc628580725@nixpkgs.nixlore.dev>
In-Reply-To: <122114.patch.99e4fd867f3c@nixpkgs.nixlore.dev>
References: <122114@nixpkgs.nixlore.dev> <122114.patch.99e4fd867f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122114#discussion_r628580725
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gweled/default.nix b/pkgs/games/gweled/default.nix
> @@ -1,22 +1,26 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace configure.ac --replace "AM_GNU_GETTEXT_VERSION([0.19.8])" "AM_GNU_GETTEXT_VERSION([${gettext.version}])"
> +  '';
> +
>    nativeBuildInputs = [ wrapGAppsHook intltool autoreconfHook pkg-config ];
>  
> -  buildInputs = [ gtk2 libmikmod librsvg hicolor-icon-theme libcanberra-gtk2 ];
> +  buildInputs = [ gtk2 libmikmod librsvg hicolor-icon-theme libcanberra-gtk2 gettext ];

gettext should go in nativeBuildInputs. Usually just needs to be ran as part of a build.
