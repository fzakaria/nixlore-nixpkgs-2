From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: add path for fallback icons
Date: Sun, 18 Dec 2022 12:39:48 +0000
Message-ID: <206465.rc1051592847@nixpkgs.nixlore.dev>
In-Reply-To: <206465.patch.91b2c4bf9238@nixpkgs.nixlore.dev>
References: <206465@nixpkgs.nixlore.dev> <206465.patch.91b2c4bf9238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206465#discussion_r1051592847
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -160,6 +160,7 @@ stdenv.mkDerivation rec {
>    preFixup = ''
>      gappsWrapperArgs+=(
>        --prefix GSETTINGS_SCHEMA_DIR : "$out/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas/"
> +      --prefix XDG_DATA_DIRS : "${breeze-icons}/share/"

Alternatively, we have `XDG_ICON_DIRS` (this is Nixpkgs-specific, not really a XDG standard variable) that can pick up icon themes from `buildInputs`. You can learn more about it from the [manual](https://nixos.org/manual/nixpkgs/unstable/#ssec-gnome-packaging).

```suggestion
      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS"
```
