From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdlauncher: init at 1.1.30
Date: Tue, 27 Jun 2023 21:25:50 +0000
Message-ID: <240023.rc1244378621@nixpkgs.nixlore.dev>
In-Reply-To: <240023.patch.3a181b6f9d04@nixpkgs.nixlore.dev>
References: <240023@nixpkgs.nixlore.dev> <240023.patch.3a181b6f9d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240023#discussion_r1244378621
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gdlauncher/default.nix b/pkgs/games/gdlauncher/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = pkgs.fetchurl {
> +    url = "https://github.com/gorilla-devs/GDLauncher/releases/download/v${version}/GDLauncher-linux-setup.AppImage";
> +    hash = "sha256-4cXT3exhoMAK6gW3Cpx1L7cm9Xm0FK912gGcRyLYPwM=";
> +  };
> +
> +  appimageContents = pkgs.appimageTools.extractType2 { inherit name src; };
> +in
> +pkgs.appimageTools.wrapType2 rec {

the rec keyword here stands for recursive, if it's set (which it doesn't have to be) you can use attributes defined in the same scope in which say are defined.
