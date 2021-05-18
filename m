From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Tue, 18 May 2021 14:55:13 +0000
Message-ID: <118232.rc634464374@nixpkgs.nixlore.dev>
In-Reply-To: <118232.rc634338347@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.rc634338347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r634464374
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,278 @@
> [...]
> +    Returns a tuple with the hash (Nix-compatible) of the zip file and the hex-encoded content of its metadata.json.
> +    """
> +
> +    # The download URLs follow this schema
> +    uuid = uuid.replace("@", "")
> +    url: str = f"https://extensions.gnome.org/extension-data/{uuid}.v{version}.shell-extension.zip"
> +
> +    # Yes, we download that file three times:

This is mostly a historic artifact of how things went. In an ideal world, only the `nix-prefetch-url` would be needed anyways. If you don't consider this a blocker, I'd like to improve this in a second PR.

> And for maintainer, you could just log the URL.

No, I need the full zip files in order to debug potential issues.
