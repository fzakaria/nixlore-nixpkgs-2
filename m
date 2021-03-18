From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Thu, 18 Mar 2021 12:42:06 +0000
Message-ID: <108414.rc596830742@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r596830742
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,247 @@
> [...]
> +
> +                for extension in data:
> +                    extensions += [extension]
> +
> +                # If our page isn't "full", it must have been the last one
> +                if responseLength < 25:
> +                    logging.debug(
> +                        f"\tThis page only has {responseLength} entries, so it must be the last one."

Logging should never use f-strings. The idea is that the expensive operation of substituting some strings in there should only be done if the log level requires it and otherwise it should be constant cost to skip this line.

I'll not be pedantic on this here as well this isn't a real application anyway...
