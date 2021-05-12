From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-inform7: init at unstable-2021-04-06
Date: Wed, 12 May 2021 16:33:17 +0000
Message-ID: <122642.rc631211173@nixpkgs.nixlore.dev>
In-Reply-To: <122642.rc630810222@nixpkgs.nixlore.dev>
References: <122642@nixpkgs.nixlore.dev> <122642.rc630810222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122642#discussion_r631211173
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-inform7/default.nix b/pkgs/applications/editors/gnome-inform7/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +      sha256 = "eRh/9pYvdfbdbdJQ7pYMLq5p91I+rtyb/AqEGfakjKs=";
> +    };
> +    nativeBuildInputs = [ meson ninja pkg-config docbook2x docbook_xml_xslt ];
> +    buildInputs = [
> +      gnome3.gtk
> +      gobjectIntrospection
> +      gnome3.vala
> +      gnome2.gtk-doc

Generally C libraries are in top-level namespace these days so you would try `all-packages.nix` first. I would also recommend package search but it looks like it actually prefers the deprecated aliases. Yikes, opened https://github.com/NixOS/nixos-search/issues/306.
