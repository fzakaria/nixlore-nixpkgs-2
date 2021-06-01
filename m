From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 09:23:49 +0000
Message-ID: <125180.rc642934715@nixpkgs.nixlore.dev>
In-Reply-To: <125180.rc642916956@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev> <125180.rc642916956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#discussion_r642934715
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-panel/modulesdir-env-var.patch b/pkgs/desktops/gnome/misc/gnome-panel/modulesdir-env-var.patch
> @@ -0,0 +1,43 @@
> [...]
> +index c0e90b90d..8d5d490ad 100644
> +--- a/data/pkgconfig/libgnome-panel.pc.in
> ++++ b/data/pkgconfig/libgnome-panel.pc.in
> +@@ -4,7 +4,6 @@ libdir=@libdir@
> + includedir=@includedir@
> + datarootdir=@datarootdir@
> + layoutsdir=@datadir@/gnome-panel/layouts
> +-modulesdir=@libdir@/gnome-panel/modules

The idea with modulesdir is that applet packages should install their applets there (like `/usrlib/gnome-panel/...`), but this doesn't work on Nix. I decided to replace it with a bogus path so that applet packages fail to build unless they handle this.
