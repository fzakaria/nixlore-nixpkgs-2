From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnome.gnome-nettool:_3.8.1_=E2=86=92_42.0?=
Date: Thu, 07 Apr 2022 17:02:16 +0000
Message-ID: <167725.rc845377432@nixpkgs.nixlore.dev>
In-Reply-To: <167725.rc845268359@nixpkgs.nixlore.dev>
References: <167725@nixpkgs.nixlore.dev> <167725.rc845268359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167725#discussion_r845377432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-nettool/default.nix b/pkgs/desktops/gnome/apps/gnome-nettool/default.nix
> @@ -1,36 +1,71 @@
> [...]
> -    gtk3 wrapGAppsHook libgtop intltool itstool libxml2
> -    gnome.adwaita-icon-theme
> +    glib
> +    gtk3
> +    libgtop
>    ];
>  
> -  propagatedUserEnvPkgs = [ nmap inetutils ];

Yeah. according to https://unix.stackexchange.com/a/400354/41260 inetutils is more limited. So we probably want `--prefix` with `iputils nmap inetutils` (or maybe `traceroute` before `inetutils` if the program also expects that version). Either way, this is probably a bug that should be reported upstream.
