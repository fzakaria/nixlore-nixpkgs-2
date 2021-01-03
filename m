From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: fix darwin build
Date: Sun, 03 Jan 2021 21:25:26 +0000
Message-ID: <108349.rc551056196@nixpkgs.nixlore.dev>
In-Reply-To: <108349.patch.089445a0e265@nixpkgs.nixlore.dev>
References: <108349@nixpkgs.nixlore.dev> <108349.patch.089445a0e265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108349#discussion_r551056196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
> @@ -32,8 +32,9 @@ stdenv.mkDerivation rec {
>      rev = "v${version}";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig wayland ]
> -                      ++ optional withVulkan makeWrapper;
> +  nativeBuildInputs = [ pkgconfig ]
> +                      ++ optional withVulkan makeWrapper
> +                      ++ optional stdenv.isLinux wayland;

```suggestion
    ++ optionals withVulkan [ makeWrapper ]
    ++ optionals stdenv.isLinux [ wayland ];
```
