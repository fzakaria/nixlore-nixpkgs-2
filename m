From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferdium: add support of wayland
Date: Tue, 14 Mar 2023 00:28:45 +0000
Message-ID: <207076.rc1134746735@nixpkgs.nixlore.dev>
In-Reply-To: <207076.patch.f3fbb7e5fcf0@nixpkgs.nixlore.dev>
References: <207076@nixpkgs.nixlore.dev> <207076.patch.f3fbb7e5fcf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207076#discussion_r1134746735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
> @@ -66,12 +76,33 @@ stdenv.mkDerivation rec {
> [...]
> +    wayland
> +    pipewire
>    ];
> +
>    runtimeDependencies = [ stdenv.cc.cc.lib (lib.getLib udev) libnotify libappindicator-gtk3 ];
> +  libPath = lib.makeLibraryPath buildInputs
> +    + lib.optionalString (stdenv.is64bit)
> +    (":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs)

```suggestion
    + lib.optionalString stdenv.is64bit (":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs)
```
otherwise the formatting is confusing
