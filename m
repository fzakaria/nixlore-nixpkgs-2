From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Mon, 01 Feb 2021 18:20:40 +0000
Message-ID: <108414.rc568040800@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r568040800
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,136 @@
> [...]
> +
> +                # Throw away that 'pk' key. What is it for?
> +                extension["shell_version_map"] = {
> +                    k: v["version"] for k, v in extension["shell_version_map"].items()
> +                }
> +                # Transform shell_version_map to be more useful for us. Also throw away unwanted versions
> +                extension["shell_version_map"] = generate_extension_versions(
> +                    extension["shell_version_map"], extension["uuid"]

You are reusing the `shell_version_map` here. Perhaps the previous assignment doesn't have to be stored in `extension`? Maybe also give them names that make it clearer why both of them exist (with the same name...).
