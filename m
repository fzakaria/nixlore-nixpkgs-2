From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gnome shell extension pano
Date: Tue, 13 Sep 2022 13:51:17 +0000
Message-ID: <189091.rc969657735@nixpkgs.nixlore.dev>
In-Reply-To: <189091.patch.80c746afb203@nixpkgs.nixlore.dev>
References: <189091@nixpkgs.nixlore.dev> <189091.patch.80c746afb203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189091#discussion_r969657735
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/pano/default.nix b/pkgs/desktops/gnome/extensions/pano/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +        "${pango.dev}/share/gir-1.0"
> +      ];
> +    in
> +    [
> +      (substituteAll {
> +        src = ./xdg_data_dirs.patch;
> +        xdg_data_dirs = "${dataDirPaths}";
> +      })

Is adding  `gobject-introspection` to `nativeBuildInputs` not sufficient to set `XDG_DATA_DIRS` at build time and manually calling `export XDG_DATA_DIRS="${gnome.gnome-shell}/share/gnome-shell:${gnome.mutter}/lib/mutter-10:$XDG_DATA_DIRS"` in `buildPhase` for the non-standard paths? I would expect the non-existent FHS paths to be ignored.
