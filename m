From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Tue, 19 Dec 2023 16:31:41 +0000
Message-ID: <257780.rc1431664605@nixpkgs.nixlore.dev>
In-Reply-To: <257780.patch.ca777ffc27f7@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.patch.ca777ffc27f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1431664605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/generic.nix b/pkgs/applications/misc/blender/generic.nix
> @@ -0,0 +1,293 @@
> [...]
> +    ++ lib.optionals waylandSupport [
> +      wayland wayland-protocols libffi libxkbcommon dbus
> +    ] ++ (if lib.versionAtLeast version "4.0" then [libdecor'] else [libdecor])
> +    ++ lib.optionals (!stdenv.isAarch64) [
> +      openimagedenoise
> +      embree
> +    ]
> +    ++ (if (!stdenv.isDarwin) then [

```suggestion
    ] ++ lib.optionals waylandSupport [
      wayland wayland-protocols libffi libxkbcommon dbus
    ] ++ [
      (if lib.versionAtLeast version "4.0" then libdecor' else libdecor)
    ] ++ lib.optionals (!stdenv.isAarch64) [
      openimagedenoise
      embree
    ]
    ++ (if (!stdenv.isDarwin) then [
```
