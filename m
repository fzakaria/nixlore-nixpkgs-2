From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Tue, 02 Feb 2021 10:12:53 +0000
Message-ID: <108414.rc568479970@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc568037401@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc568037401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r568479970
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

The uuid is basically an e-mail address. It is used in the download url for the extension, but without the '@' for some reason. I don't know if other uuid schemas are valid and how they encode in the url. I assume the uuid being an e-mail address is a hard requirement and therefore the '@' is contained exactly once.
