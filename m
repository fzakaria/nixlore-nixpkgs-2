From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Thu, 18 Mar 2021 12:43:36 +0000
Message-ID: <108414.rc596831708@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r596831708
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,247 @@
> [...]
> +    return string.encode("unicode-escape").decode().replace("\\n", "\n")
> +
> +
> +# Keep track of all names that have been used till now to detect collisions.
> +# This works because we deterministically process all extensions in historical order
> +# The outer dict level is the shell version, as we are tracking duplicates only per same Shell version.
> +# key: shell version, value: Dict with key: pname, value: list of UUIDs with that pname
> +package_name_registry: Dict[str, Dict[str, List[str]]] = {}

Please keep the code that does "static initialisation" to one place. Can you move this up to the place where you define the supported versions?
