From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfbgraph: 0.2.3 -> 0.2.4
Date: Mon, 10 Aug 2020 11:07:53 +0000
Message-ID: <95048.rc467832038@nixpkgs.nixlore.dev>
In-Reply-To: <95048.rc467831498@nixpkgs.nixlore.dev>
References: <95048@nixpkgs.nixlore.dev> <95048.rc467831498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95048#discussion_r467832038
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gfbgraph/default.nix b/pkgs/development/libraries/gfbgraph/default.nix
> @@ -1,23 +1,35 @@
> [...]
> -  nativeBuildInputs = [ pkgconfig gobject-introspection ];
> +  nativeBuildInputs = [ pkgconfig gobject-introspection gtk-doc autoreconfHook ];
>    buildInputs = [ glib gnome-online-accounts ];
>    propagatedBuildInputs = [ libsoup json-glib librest ];
>  
>    configureFlags = [ "--enable-introspection" ];
>  
> +  patchPhase = ''

Also, `patchShebangs` should handle the shebang substitution.
