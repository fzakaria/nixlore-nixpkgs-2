From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Mon, 01 Feb 2021 18:21:00 +0000
Message-ID: <108414.rc568041003@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r568041003
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,136 @@
> [...]
> +                    extension["shell_version_map"], extension["uuid"]
> +                )
> +                if not extension["shell_version_map"]:
> +                    # No compatible versions found
> +                    continue
> +
> +                # Parse something like "/extension/1475/battery-time/" and output "battery-time-1475"
> +                def pname_from_url(url: str) -> str:

Docstring that comment and move the function out of the loop. We don't have to redefine it over and over again for each extension when the function is pure.
