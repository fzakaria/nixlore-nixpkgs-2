From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Wed, 17 Feb 2021 13:13:45 +0000
Message-ID: <108414.rc577599425@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc568047641@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc568047641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r577599425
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

That's a tricky question. The license is not annotated anywhere in the metadata. Some git repositories also apparently forgot to add one at all. I don't know if the extensions.gnome.org site does any licensing foo when uploading an extension.

Is there a "unknown" license attribute? We may want to play it safe and conservatively call all extensions "non-free" …
