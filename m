From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pitivi: pass hicolor-theme to fix missing icons
Date: Sat, 09 Sep 2023 22:43:24 +0000
Message-ID: <254279.rc1320661988@nixpkgs.nixlore.dev>
In-Reply-To: <254279.rc1320633384@nixpkgs.nixlore.dev>
References: <254279@nixpkgs.nixlore.dev> <254279.rc1320633384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254279#discussion_r1320661988
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pitivi/default.nix b/pkgs/applications/video/pitivi/default.nix
> @@ -74,6 +75,13 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    ];
>  
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      # The icon theme is hardcoded.
> +      --prefix XDG_DATA_DIRS : "${hicolor-icon-theme}/share"
> +      )
> +    '';

Are you using anything to format the nix files ? In order so I can fix this for once and for all ?
