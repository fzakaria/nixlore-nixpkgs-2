From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pitivi: pass hicolor-theme to fix missing icons
Date: Sun, 10 Sep 2023 09:15:17 +0000
Message-ID: <254279.rc1320729863@nixpkgs.nixlore.dev>
In-Reply-To: <254279.rc1320633384@nixpkgs.nixlore.dev>
References: <254279@nixpkgs.nixlore.dev> <254279.rc1320633384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254279#discussion_r1320729863
X-GitHub-Login: wegank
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

I use nixpkgs-fmt, but the choice shouldn't matter too much. The aim is to ensure consistency of the format in the file, with `postPatch` for example.
