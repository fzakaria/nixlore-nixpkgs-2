From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Wed, 17 Mar 2021 17:13:42 +0000
Message-ID: <108414.rc596225336@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc568037401@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc568037401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r596225336
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,136 @@
> [...]
> +    return extension_versions
> +
> +
> +# Download the extension and hash it
> +def fetch_sha256sum(uuid: str, version: str) -> str:
> +    import hashlib, base64
> +
> +    uuid = uuid.replace("@", "")

Just for the record: the UUID is an arbitrary, opaque text string for our purposes. It may even contain multiple '@' or none at all. The download URL is constructed by stripping the UUID of their '@'s and inserting that into some schema.
