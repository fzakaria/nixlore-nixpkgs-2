From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: init at 22.06.1
Date: Tue, 09 Nov 2021 14:10:55 +0000
Message-ID: <126481.rc745652061@nixpkgs.nixlore.dev>
In-Reply-To: <126481.patch.c7cb6f953936@nixpkgs.nixlore.dev>
References: <126481@nixpkgs.nixlore.dev> <126481.patch.c7cb6f953936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126481#discussion_r745652061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix
> @@ -0,0 +1,76 @@
> [...]
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      # Thumbnailers
> +      --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
> +      --prefix XDG_DATA_DIRS : "${librsvg}/share"
> +      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"

```suggestion
      --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share:${librsvg}/share:${shared-mime-info}/share"
```

Is there no lib.makeSharePath or similar function like there is makeBinPath?
