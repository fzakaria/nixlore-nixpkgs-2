From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move some qt5 style packages to qt5-packages.nix
Date: Tue, 03 Nov 2020 14:38:49 +0000
Message-ID: <102594.rc516715307@nixpkgs.nixlore.dev>
In-Reply-To: <102594.rc516634226@nixpkgs.nixlore.dev>
References: <102594@nixpkgs.nixlore.dev> <102594.rc516634226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102594#discussion_r516715307
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -9,8 +9,18 @@ let
>    isQGnome = cfg.platformTheme == "gnome" && builtins.elem cfg.style ["adwaita" "adwaita-dark"];
>    isQtStyle = cfg.platformTheme == "gtk2" && !(builtins.elem cfg.style ["adwaita" "adwaita-dark"]);
>  
> -  packages = if isQGnome then [ pkgs.qgnomeplatform pkgs.adwaita-qt ]
> -    else if isQtStyle then [ pkgs.libsForQt5.qtstyleplugins ]
> +  packages = if isQGnome then [

TBH I don't use it as well. I think it just sets some env vars and adds packages to the system path, not sure how exactly that does what it should, but @worldofpeace is the author of it so they should know better.
