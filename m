From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Mon, 01 Feb 2021 18:22:57 +0000
Message-ID: <108414.rc568042241@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r568042241
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,136 @@
> [...]
> +                extension["link"] = "https://extensions.gnome.org" + extension["link"]
> +
> +                # Replace \u0123 in strings. This is required for nix < 2.3.10
> +                # extension["name"] = extension["name"].encode('unicode-escape').decode()
> +                # extension["description"] = extension["description"].encode('unicode-escape').decode()
> +
> +                # Remove unused keys
> +                del extension["screenshot"]

Maybe it would be easier to delete all the keys but a few that we explicitly list? I imagine this set might grow/change over time. We shouldn't track what we do not care about.
