From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eww: add support for svg icons
Date: Wed, 16 Aug 2023 13:34:24 +0000
Message-ID: <249515.rc1295908233@nixpkgs.nixlore.dev>
In-Reply-To: <249515.rc1295900981@nixpkgs.nixlore.dev>
References: <249515@nixpkgs.nixlore.dev> <249515.rc1295900981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249515#discussion_r1295908233
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
> @@ -22,9 +24,9 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-dC7yVJdR7mO0n+sxWwigM1Q4tbDv5ZuOINHHlUIPdA0=";
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
>  
> -  buildInputs = [ gtk3 gdk-pixbuf ] ++ lib.optional withWayland gtk-layer-shell;
> +  buildInputs = [ gtk3 gdk-pixbuf librsvg ] ++ lib.optional withWayland gtk-layer-shell;

Probably not, as that handles PNG/JPG/non-vector images.
I'll test and report.
