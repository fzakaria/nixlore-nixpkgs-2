From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Mon, 22 Feb 2021 23:17:55 +0000
Message-ID: <108414.rc580661774@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc568047641@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc568047641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r580661774
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/default.nix b/pkgs/desktops/gnome-3/extensions/default.nix
> @@ -0,0 +1,25 @@
> +{pkgs, ...}: let
> +  # Index of all scraped extensions (with supported versions)
> +  extensionsIndex = builtins.fromJSON (builtins.readFile ./extensions.json);
> +  # Filter the extensions index to the matching Gnome shell version.
> +  filterShellVersion = shell-version: extensions-index:
> +    (builtins.map (e: {
> +      inherit (e) uuid name description link pname;

Turns out it's all bright and shiny: https://wiki.gnome.org/Projects/GnomeShell/Extensions/Review#Licensing GPLv2+
