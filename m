From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: init at 1.2.2
Date: Mon, 30 May 2022 21:14:26 +0000
Message-ID: <171304.rc885080138@nixpkgs.nixlore.dev>
In-Reply-To: <171304.patch.62188e8b0fb7@nixpkgs.nixlore.dev>
References: <171304@nixpkgs.nixlore.dev> <171304.patch.62188e8b0fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171304#discussion_r885080138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/warpd/default.nix b/pkgs/applications/accessibility/warpd/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    wayland
> +    cairo
> +    libxkbcommon
> +  ] else
> +    (with xorg; [ libXi libXinerama libXft libXfixes libXtst libX11 libXext ]);
> +
> +  PLATFORM = if (waylandBuild && stdenv.isDarwin) then
> +    builtins.abort "Wayland not support on Darwin!"

```suggestion
    throw "Wayland not support on Darwin!"
```
