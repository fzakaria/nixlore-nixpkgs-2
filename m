From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-secrets: 6.1 -> 6.4
Date: Wed, 27 Apr 2022 15:21:12 +0000
Message-ID: <170479.rc859933631@nixpkgs.nixlore.dev>
In-Reply-To: <170479.patch.770ef9e27fd6@nixpkgs.nixlore.dev>
References: <170479@nixpkgs.nixlore.dev> <170479.patch.770ef9e27fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170479#discussion_r859933631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnome-secrets/default.nix b/pkgs/applications/misc/gnome-secrets/default.nix
> @@ -45,21 +45,19 @@ python3Packages.buildPythonApplication rec {
>      glib
>      gdk-pixbuf
>      libadwaita
> +    # Use same libpwquality from pythonPackages instead of redundant pkgs.libpwquality
> +    # TODO: better way to get this output, or make meson not check for dependency?
> +    (libpwquality.override { enablePython = true; inherit (python3Packages) python; })

I think we should move this into top-level or where the package attr for gnome-secrets is defined. Having it inlined is problematic when it is used in multiple places.
