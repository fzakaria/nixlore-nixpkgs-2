From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webp-pixbuf-loader: init at 0.0.3
Date: Fri, 17 Jun 2022 20:03:02 +0000
Message-ID: <152312.rc900470678@nixpkgs.nixlore.dev>
In-Reply-To: <152312.patch.6f0689ddca3b@nixpkgs.nixlore.dev>
References: <152312@nixpkgs.nixlore.dev> <152312.patch.6f0689ddca3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152312#discussion_r900470678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webp-pixbuf-loader/default.nix b/pkgs/development/libraries/webp-pixbuf-loader/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "-Dgdk_pixbuf_moduledir=${placeholder "out"}/${moduleDir}"
> +  ];
> +
> +  # The .thumbnailer file calls gdk-pixbuf-thumbnailer incorrectly.
> +  # First, it looks for it in this package's bin rather than the gdk-pixbuf bin.
> +  # Second, it assumes gdk-pixbuf-thumbnailer can find the webp loader in the loaders.cache referenced by environment variable, breaking containment.
> +  # So we replace it with a wrapped executable.
> +  prePatch = ''

```suggestion
  postPatch = ''
```
