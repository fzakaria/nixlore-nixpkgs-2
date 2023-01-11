From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: 1.3.4 -> 1.3.5
Date: Wed, 11 Jan 2023 20:27:11 +0000
Message-ID: <207065.rc1067426778@nixpkgs.nixlore.dev>
In-Reply-To: <207065.patch.e17ff3ff4503@nixpkgs.nixlore.dev>
References: <207065@nixpkgs.nixlore.dev> <207065.patch.e17ff3ff4503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207065#discussion_r1067426778
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
> @@ -2,48 +2,37 @@
> [...]
> -    libXext
> -  ];
> +  buildInputs =
> +    []
> +    ++ lib.optionals withWayland
> +      [ cairo libxkbcommon wayland ]
> +    ++ lib.optionals withX
> +      [ libXi libXinerama libXft libXfixes libXtst libX11 libXext ];

I think this will look much cleaner.
```suggestion
  buildInputs = lib.optionals withWayland [
    cairo
    libxkbcommon
    wayland
  ] ++ lib.optionals withX [
    libXi
    libXinerama
    libXft
    libXfixes
    libXtst
    libX11
    libXext
  ];
```
