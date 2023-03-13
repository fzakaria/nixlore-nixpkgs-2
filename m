From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 1.0.4
Date: Mon, 13 Mar 2023 16:16:34 +0000
Message-ID: <220964.rc1134246402@nixpkgs.nixlore.dev>
In-Reply-To: <220964.patch.f7986da98e75@nixpkgs.nixlore.dev>
References: <220964@nixpkgs.nixlore.dev> <220964.patch.f7986da98e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220964#discussion_r1134246402
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovim-gtk.nix b/pkgs/applications/editors/neovim/neovim-gtk.nix
> @@ -0,0 +1,40 @@
> [...]
> +  cargoHash = "sha256-9eZwCOP4xQtFOieqVRBAdXZrXmzdnae6PexGJ/eCyYc=";
> +
> +  nativeBuildInputs = [ wrapGAppsHook4 pkg-config ];
> +
> +  buildInputs = [ gdk-pixbuf gtk4 pango vte-gtk4 ];
> +
> +  postInstall = ''
> +    make DESTDIR=/ PREFIX=$out install-resources

```suggestion
    make PREFIX=$out install-resources
```
