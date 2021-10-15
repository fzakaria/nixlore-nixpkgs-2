From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-backgrounds: stable image paths
Date: Fri, 15 Oct 2021 15:13:20 +0000
Message-ID: <134509.rc729909705@nixpkgs.nixlore.dev>
In-Reply-To: <134509.patch.35279a22be2a@nixpkgs.nixlore.dev>
References: <134509@nixpkgs.nixlore.dev> <134509.patch.35279a22be2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134509#discussion_r729909705
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-backgrounds/stable-dir.patch b/pkgs/desktops/gnome/core/gnome-backgrounds/stable-dir.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 2175a16..cf521df 100644
> +--- a/backgrounds/meson.build
> ++++ b/backgrounds/meson.build
> +@@ -1,5 +1,5 @@
> + dataconf = configuration_data()
> +-dataconf.set('BACKGROUNDDIR', backgrounddir)
> ++dataconf.set('BACKGROUNDDIR', '/run/current-system/sw/share/backgrounds/gnome')
> +-dataconf.set('datadir', datadir)

As I understand it, `datadir` is just used in `adwaita-timed.xml`, not the [`gnome-backgrounds.xml`](https://gitlab.gnome.org/GNOME/gnome-backgrounds/-/blob/9504640e3313415a60796e80f63f9c447bd813fb/backgrounds/gnome-backgrounds.xml.in) so we can probably leave it as is.
