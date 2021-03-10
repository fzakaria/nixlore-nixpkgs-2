From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Wed, 10 Mar 2021 23:53:10 +0000
Message-ID: <108414.rc591964700@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc591944916@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc591944916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r591964700
X-GitHub-Login: piegamesde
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

🤦🤦

Well, at least that explains why I didn't find any naming collisions … ideally, packages would be added as they are processed in order to check for duplicate names.
