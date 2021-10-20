From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Wed, 20 Oct 2021 11:10:41 +0000
Message-ID: <141866.rc732663749@nixpkgs.nixlore.dev>
In-Reply-To: <141866.patch.da437fc17024@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev> <141866.patch.da437fc17024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#discussion_r732663749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
> @@ -47,7 +47,11 @@ let
> [...]
>        pyxdg
>        pygobject3
> -    ];
> +    ] ++ (lib.optionals enableWayland [
> +      pywayland
> +      pywlroots
> +      xkbcommon
> +    ]);

```suggestion
    ] ++ lib.optionals enableWayland [
      pywayland
      pywlroots
      xkbcommon
    ];
```
