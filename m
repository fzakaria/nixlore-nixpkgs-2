From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] touchegg: 1.1.1 -> 2.0.8
Date: Mon, 15 Mar 2021 15:42:26 +0000
Message-ID: <116393.rc594450166@nixpkgs.nixlore.dev>
In-Reply-To: <116393.patch.fc1f539222bb@nixpkgs.nixlore.dev>
References: <116393@nixpkgs.nixlore.dev> <116393.patch.fc1f539222bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116393#discussion_r594450166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/touchegg/default.nix b/pkgs/tools/inputmethods/touchegg/default.nix
> @@ -1,26 +1,39 @@
> [...]
> +    xorg.libXrandr
> +    xorg.libXi
> +    xorg.libXdmcp
> +    xorg.libpthreadstubs
> +    xorg.libxcb
> +    gtk3-x11
> +    pcre
> +  ];

```suggestion
    cairo
    gtk3-x11
    pcre
  ] ++ (with xorg; [
    libX11
    libXtst
    libXrandr
    libXi
    libXdmcp
    libpthreadstubs
    libxcb
  ]);
```
