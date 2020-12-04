From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plater: improve plater-gui
Date: Fri, 04 Dec 2020 12:22:44 +0000
Message-ID: <105860.rc536061416@nixpkgs.nixlore.dev>
In-Reply-To: <105860.patch.3f7d4ad15264@nixpkgs.nixlore.dev>
References: <105860@nixpkgs.nixlore.dev> <105860.patch.3f7d4ad15264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105860#discussion_r536061416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plater/default.nix b/pkgs/applications/misc/plater/default.nix
> @@ -17,8 +18,23 @@ mkDerivation rec {
>      sha256 = "0r20mbzd16zv1aiadjqdy7z6sp09rr6lgfxhvir4ll3cpakkynr4";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> -  buildInputs = [ libGLU qtbase ];
> +  nativeBuildInputs = [ cmake qt5.wrapQtAppsHook ];

I am not fully sure here but I think not passing in qt5 is preferred because then versions are not mixed and set by ``libsForQt5.callPackage``.
