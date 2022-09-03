From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: Handle post-merge reviews
Date: Sat, 03 Sep 2022 11:29:50 +0000
Message-ID: <189562.rc962141963@nixpkgs.nixlore.dev>
In-Reply-To: <189562.rc962131135@nixpkgs.nixlore.dev>
References: <189562@nixpkgs.nixlore.dev> <189562.rc962131135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189562#discussion_r962141963
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -37,39 +34,28 @@ stdenv.mkDerivation rec {
> [...]
> +    gobject-introspection
>      desktop-file-utils
>      blueprint-compiler
>      ninja
> -    # For post-install.py
> -    python3
> -    gtk3-x11 # For gtk-update-icon-cache
> -    glib # For glib-compile-schemas

But even without these deps, I see in the build log:

```
video-trimmer> Running custom install script '/nix/store/nyh250f91cc587q88k9ib0zacnaz00pw-glib-2.72.3-dev/bin/glib-compile-schemas /nix/store/5piym5m42r189fbmm0ilx5pm90mf5djl-video-trimmer-0.7.1/share/glib-2.0/schemas'
video-trimmer> Running custom install script '/nix/store/23vzqmbckdp67m9dfs99fph7n04s5zl1-gtk4-4.6.6/bin/gtk4-update-icon-cache -q -t -f /nix/store/5piym5m42r189fbmm0ilx5pm90mf5djl-video-trimmer-0.7.1/share/icons/hicolor'
video-trimmer> Running custom install script '/nix/store/bd0kq754x419z6mh0z9w3rxyy4s88k4n-desktop-file-utils-0.26/bin/update-desktop-database -q /nix/store/5piym5m42r189fbmm0ilx5pm90mf5djl-video-trimmer-0.7.1/share/applications'
```

Is it because `gtk4` is in the `buildInputs`? Do you wish to put `gtk4` in both `nativeBuildInputs` and `buildInputs`?
