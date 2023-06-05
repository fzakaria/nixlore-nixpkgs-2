From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: compile schemas if present
Date: Mon, 05 Jun 2023 13:32:27 +0000
Message-ID: <235948.rc1218082686@nixpkgs.nixlore.dev>
In-Reply-To: <235948.patch.37695f78bb9b@nixpkgs.nixlore.dev>
References: <235948@nixpkgs.nixlore.dev> <235948.patch.37695f78bb9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235948#discussion_r1218082686
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
> @@ -36,9 +36,13 @@ let
> [...]
>        '';
>      };
> +    nativeBuildInputs = with pkgs; [ glib ];
>      dontBuild = true;
>      installPhase = ''
>        runHook preInstall
> +      if [ -d schemas ]; then
> +        glib-compile-schemas --strict schemas

Is it better to be in `buildPhase` instead of `installPhase`?
