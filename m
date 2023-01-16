From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-epub-thumbnailer: init at 1.7
Date: Mon, 16 Jan 2023 21:43:40 +0000
Message-ID: <211138.rc1071593634@nixpkgs.nixlore.dev>
In-Reply-To: <211138.patch.eb37ec00ff77@nixpkgs.nixlore.dev>
References: <211138@nixpkgs.nixlore.dev> <211138.patch.eb37ec00ff77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211138#discussion_r1071593634
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnome-epub-thumbnailer/default.nix b/pkgs/applications/misc/gnome-epub-thumbnailer/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnome-epub-thumbnailer";
> +  version = "1.7";
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/gnome-epub-thumbnailer/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://gnome/sources/gnome-epub-thumbnailer/${lib.versions.majorMinor version}/gnome-epub-thumbnailer-${version}.tar.xz";
```

to make it less annoying when overriding `src`.
