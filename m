From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Mon, 10 May 2021 09:14:12 +0000
Message-ID: <118232.rc629199678@nixpkgs.nixlore.dev>
In-Reply-To: <118232.rc629193823@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.rc629193823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r629199678
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome-3/extensions/buildGnomeExtension.nix
> @@ -0,0 +1,63 @@
> [...]
> +      # The download URL may change content over time. This is because the
> +      # metadata.json is automatically generated, and parts of it can be changed
> +      # without making a new release. We simply substitute the possibly changed fields
> +      # with their content from when we last updated, and thus get a deterministic output
> +      # hash.
> +      extraPostFetch = let
> +        # The replacement of \\u -> \u is to undo a workaround we do in update-extensions.py which does the opposite operation,
> +        # because Nix can't handle unicode in JSON. The other substitutions are fallout from the previous.

Yeah, it is still too soon to get rid of this. Just adding a note for future reference.
