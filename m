From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnome.gnome-nettool:_3.8.1_=E2=86=92_42.0?=
Date: Thu, 07 Apr 2022 16:31:23 +0000
Message-ID: <167725.rc845350598@nixpkgs.nixlore.dev>
In-Reply-To: <167725.rc845268359@nixpkgs.nixlore.dev>
References: <167725@nixpkgs.nixlore.dev> <167725.rc845268359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167725#discussion_r845350598
X-GitHub-Login: bobby285271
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

(Sorry I am not able to test IPv6 related stuff currently :crying_cat_face:) Is inetutils a good provider for e.g. `ping6`? For example by using `ping` provided by inetutils (can be tested by changing `--suffix PATH` to `--prefix PATH`), I got:
```
ping: invalid option -- 'b'
Try 'ping --help' or 'ping --usage' for more information.
```
https://user-images.githubusercontent.com/20080233/162252061-b95153ff-fc67-4f67-88d7-276519ed6836.png
