From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libappindicator: 12.10.0 -> 12.10.1.201020200706.1
Date: Tue, 25 Aug 2020 20:29:42 +0000
Message-ID: <96296.rc476718266@nixpkgs.nixlore.dev>
In-Reply-To: <96296.rc476714234@nixpkgs.nixlore.dev>
References: <96296@nixpkgs.nixlore.dev> <96296.rc476714234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96296#discussion_r476718266
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libappindicator/default.nix b/pkgs/development/libraries/libappindicator/default.nix
> @@ -1,32 +1,41 @@
> [...]
> +  sourceRoot = "~indicator-applet-developers/libappindicator/trunk";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoreconfHook
> +    vala
> +    gobject-introspection
> +    gnome2.gtkdoc # couldn't find a gnome3.gtkdoc related tool

both versions need it, but it's essentially just needed to call `gtkdocize` as part of the `autogen.sh` pre-configure
