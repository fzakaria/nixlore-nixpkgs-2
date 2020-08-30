From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonata: fix gsettings schemas
Date: Sun, 30 Aug 2020 08:33:23 +0000
Message-ID: <96622.rc479740193@nixpkgs.nixlore.dev>
In-Reply-To: <96622.rc479739734@nixpkgs.nixlore.dev>
References: <96622@nixpkgs.nixlore.dev> <96622.rc479739734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96622#discussion_r479740193
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonata/default.nix b/pkgs/applications/audio/sonata/default.nix
> @@ -16,7 +16,7 @@ in buildPythonApplication rec {
>  
>    disabled = !isPy3k;
>  
> -  nativeBuildInputs = [ pkgconfig gettext ];
> +  nativeBuildInputs = [ pkgconfig gettext glib ];

actually, the dependencies in here are very strange. `gobject-introspection` is propagated, but that  isn't a python dependency. `gobject-introspection` should be native  and `gtk3` should be build.
It also uses `pythonPath` and `propagatedBuildInputs`, and for a python package I don't see why we couldn't just use `pythonPath`. Also note that gobject-introspection's setup-hook isn't working correctly here https://github.com/NixOS/nixpkgs/issues/56943, so you need to set `strictDeps = false`. Also reference the issue in a comment above that line.
