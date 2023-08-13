From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: init at 0.13.0
Date: Sun, 13 Aug 2023 22:44:22 +0000
Message-ID: <241277.rc1292868311@nixpkgs.nixlore.dev>
In-Reply-To: <241277.rc1253018469@nixpkgs.nixlore.dev>
References: <241277@nixpkgs.nixlore.dev> <241277.rc1253018469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241277#discussion_r1292868311
X-GitHub-Login: donovanglover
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

@yavko So I don't notice a difference but I don't use hidpi. Can you confirm that this is still needed? If so, I'll need to figure something out to avoid the double wrapping with `wrapProgram` in `postInstall`.
