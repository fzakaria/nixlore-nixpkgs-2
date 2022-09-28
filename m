From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webp-pixbuf-loader: init at 0.0.3
Date: Wed, 28 Sep 2022 22:28:48 +0000
Message-ID: <152312.rc982911549@nixpkgs.nixlore.dev>
In-Reply-To: <152312.patch.6f0689ddca3b@nixpkgs.nixlore.dev>
References: <152312@nixpkgs.nixlore.dev> <152312.patch.6f0689ddca3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152312#discussion_r982911549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webp-pixbuf-loader/default.nix b/pkgs/development/libraries/webp-pixbuf-loader/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  # The .thumbnailer file calls gdk-pixbuf-thumbnailer incorrectly.
> +  # First, it looks for it in this package's bin rather than the gdk-pixbuf bin.
> +  # Second, it assumes gdk-pixbuf-thumbnailer can find the webp loader in the loaders.cache referenced by environment variable, breaking containment.
> +  # So we replace it with a wrapped executable.
> +  postPatch = ''
> +    substituteInPlace webp-pixbuf.thumbnailer.in --replace @bindir@/gdk-pixbuf-thumbnailer $out/bin/webp-thumbnailer
> +  '';

Please move postPatch after src.
