From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-secrets: 6.1 -> 6.4
Date: Wed, 27 Apr 2022 23:12:47 +0000
Message-ID: <170479.rc860310942@nixpkgs.nixlore.dev>
In-Reply-To: <170479.rc859933631@nixpkgs.nixlore.dev>
References: <170479@nixpkgs.nixlore.dev> <170479.rc859933631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170479#discussion_r860310942
X-GitHub-Login: mvnetbiz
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

I did a little more investigation, it looks like customization.nix adds links to all a derivations outputs to each of it's output attrs, so I just use that.
