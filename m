From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu-wayland: support cross-compilation
Date: Thu, 15 Jul 2021 21:49:18 +0000
Message-ID: <130302.rc670827843@nixpkgs.nixlore.dev>
In-Reply-To: <130302.patch.f3c271e79742@nixpkgs.nixlore.dev>
References: <130302@nixpkgs.nixlore.dev> <130302.patch.f3c271e79742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130302#discussion_r670827843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu/wayland.nix b/pkgs/applications/misc/dmenu/wayland.nix
> @@ -15,9 +16,16 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ meson ninja pkg-config makeWrapper wayland-scanner ];
>    buildInputs = [ cairo pango wayland-protocols glib wayland libxkbcommon ];
>  
> +  # Patch to support cross-compilation, see https://github.com/nyyManni/dmenu-wayland/pull/23/
> +  patches = [(fetchpatch {
> +    url = "https://github.com/nyyManni/dmenu-wayland/commit/3434410de5dcb007539495395f7dc5421923dd3a.patch";
> +    sha256 = "sha256-im16kU8RWrCY0btYOYjDp8XtfGEivemIPlhwPX0C77o=";
> +  })];

```suggestion
  patches = [
    # can be removed when https://github.com/nyyManni/dmenu-wayland/pull/23 is included
    (fetchpatch {
      url = "https://github.com/nyyManni/dmenu-wayland/commit/3434410de5dcb007539495395f7dc5421923dd3a.patch";
      sha256 = "sha256-im16kU8RWrCY0btYOYjDp8XtfGEivemIPlhwPX0C77o=";
    })
  ];
```
