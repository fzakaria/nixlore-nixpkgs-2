From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Wed, 10 Mar 2021 23:21:23 +0000
Message-ID: <108414.rc591944916@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r591944916
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,188 @@
> [...]
> +def sanitize_string(string: str) -> str:
> +    '''
> +    Replace thinkgs like '\\u0123' in strings. This is required for nix < 2.3.10, as it does not support '\\u'
> +    '''
> +    # The encode-decode trick also produces "\\n", but Nix supports "\n".
> +    return string.encode('unicode-escape').decode().replace("\\n", "\n")
> +
> +package_name_registry: Set[str] = set()

This is always an empty set. Why do we have it at all? Maybe add a comment stating the purpose and why it has to be a global.
