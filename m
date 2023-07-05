From: "yavko" <yavko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: init at 0.13.0
Date: Wed, 05 Jul 2023 12:55:08 +0000
Message-ID: <241277.rc1253067133@nixpkgs.nixlore.dev>
In-Reply-To: <241277.rc1253018469@nixpkgs.nixlore.dev>
References: <241277@nixpkgs.nixlore.dev> <241277.rc1253018469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241277#discussion_r1253067133
X-GitHub-Login: yavko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ironbar/default.nix b/pkgs/applications/misc/ironbar/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    gappsWrapperArgs+=(
> +      # Thumbnailers
> +      --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
> +      --prefix XDG_DATA_DIRS : "${librsvg}/share"
> +      --prefix XDG_DATA_DIRS : "${webp-pixbuf-loader}/share"
> +      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
> +    )
> +  '';

> These were added as part of a fix for blurry images.  For flake/home manager at least, setting them did have an impact.  https://github.com/JakeStanger/ironbar/pull/122
> 
> Unsure as to what the expected behaviour here is. 

The fix was to add the GTK wrapper, but the example for the wrapper on some docs (I think nixpkgs) showed it something like this.
