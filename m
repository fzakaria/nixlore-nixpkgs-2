From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: init at 1.2.2
Date: Fri, 27 May 2022 17:48:30 +0000
Message-ID: <171304.rc883860583@nixpkgs.nixlore.dev>
In-Reply-To: <171304.patch.62188e8b0fb7@nixpkgs.nixlore.dev>
References: <171304@nixpkgs.nixlore.dev> <171304.patch.62188e8b0fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171304#discussion_r883860583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/warpd/default.nix b/pkgs/applications/accessibility/warpd/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = if waylandBuild then [
> +    wayland
> +    cairo
> +    libxkbcommon
> +  ] else
> +    (with xorg; [ libXi libXinerama libXft libXfixes libXtst libX11 libXext ]);
> +
> +  PLATFORM = if waylandBuild then "wayland" else "";

```suggestion
  PLATFORM = lib.optionalString waylandBuild "wayland";
```
