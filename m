From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Sat, 19 Mar 2022 17:18:30 +0000
Message-ID: <155044.c1073047705@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1073047705
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I built `xwayland` with
```
  programs.xwayland.enable = true;
  fonts.fontDir.enable = true;
  programs.xwayland.defaultFontPath = "/run/current-system/sw/share/X11/fonts,${pkgs.ghostscript}/share/ghostscript/fonts,built-ins";
```
I took note of the full path: `/nix/store/pqad237vf1fg8b6qs2cmvvybbi331w8s-xwayland-21.1.3`.

I then switched to the new configuration and, after launching an X application (`xfig`) I see a *different* version of `xwayland` running
```
ps -ef | grep wayland
alice       2096    2068  0 18:08 tty2     00:00:00 /nix/store/ajbzq5xrvmr7jpg4g538586nwr0r3gaq-gdm-41.0/libexec/gdm-wayland-session /nix/store/9j32fq7qb043n2bxy5dbmxni1ljz20zw-gnome-session-40.1.1/bin/gnome-session
alice       2795    2139  4 18:08 ?        00:00:00 /nix/store/l56lbrg417vj8nyhmn6xi5dyc8gbsgvi-xwayland-21.1.3/bin/Xwayland :0 -rootless -noreset -accessx -core -auth /run/user/1000/.mutter-Xwaylandauth.9JFIJ1 -listenfd 4 -listenfd 5 -displayfd 6 -listenfd 7
alice       2896    2785  0 18:08 pts/0    00:00:00 grep wayland
```
How is the `wayland` used by `gdm` choosing the `xwayland` to launch?
