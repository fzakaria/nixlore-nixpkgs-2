From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Fri, 19 Mar 2021 18:58:36 +0000
Message-ID: <105195.rc597910882@nixpkgs.nixlore.dev>
In-Reply-To: <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev> <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#discussion_r597910882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/eddie-ui/default.nix b/pkgs/applications/networking/eddie-ui/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  ];
> +
> +  # If this is not set, make command fails to find CMakeLists.txt
> +  sourceRoot= "/build/source/src/UI.GTK.Linux.Tray";
> +
> +  postPatch = ''
> +    # Fix libappindicator include directory
> +    substituteInPlace /build/source/src/UI.GTK.Linux.Tray/CMakeLists.txt --replace '/usr/include/libappindicator-0.1' '${libappindicator-gtk2.dev}/include/libappindicator-0.1';

```suggestion
    substituteInPlace /build/source/src/UI.GTK.Linux.Tray/CMakeLists.txt \
      --replace '/usr/include/libappindicator-0.1' '${libappindicator-gtk2.dev}/include/libappindicator-0.1';
```
