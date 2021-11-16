From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-compass: 1.25.0 -> 1.29.4
Date: Tue, 16 Nov 2021 14:12:38 +0000
Message-ID: <146193.rc750311930@nixpkgs.nixlore.dev>
In-Reply-To: <146193.patch.d9673a6e90fe@nixpkgs.nixlore.dev>
References: <146193@nixpkgs.nixlore.dev> <146193.patch.d9673a6e90fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146193#discussion_r750311930
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mongodb-compass/default.nix b/pkgs/tools/misc/mongodb-compass/default.nix
> @@ -42,14 +75,15 @@ let
>      xorg.libXrandr
>      xorg.libXrender
>      xorg.libXtst
> -    xorg.libXScrnSaver
> +    xorg.libxkbfile
> +    xorg.libxshmfence
>    ] + ":${stdenv.cc.cc.lib}/lib64";

Does this work :thinking: ?

```suggestion
    xorg.libxshmfence
    (lib.getLib stdenv.cc.cc)
  ];
```
