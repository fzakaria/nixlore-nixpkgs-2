From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: compile schemas if present
Date: Mon, 05 Jun 2023 20:22:54 +0000
Message-ID: <235948.rc1218554351@nixpkgs.nixlore.dev>
In-Reply-To: <235948.rc1218082686@nixpkgs.nixlore.dev>
References: <235948@nixpkgs.nixlore.dev> <235948.rc1218082686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235948#discussion_r1218554351
X-GitHub-Login: 4JX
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

As I interpreted it compiling the schemas was part of the "installation" action, though it certainly falls outside of "moving/copying stuff around to it's final place".
