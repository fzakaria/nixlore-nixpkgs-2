From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: Add support for `NIXOS_OZONE_WL`
Date: Sun, 16 Apr 2023 10:59:14 +0000
Message-ID: <226102.c1510292880@nixpkgs.nixlore.dev>
In-Reply-To: <226102@nixpkgs.nixlore.dev>
References: <226102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226102#issuecomment-1510292880
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running Joplin on wayland with Gnome 44, this recent change causing Joplin to crash at start up. 

```
[47:0416/150625.998817:ERROR:gpu_init.cc(481)] Passthrough is not supported, GL is egl, ANGLE is
[2:0416/150627.900273:ERROR:browser_main_loop.cc(271)] Gtk: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
[2:0416/150627.936704:ERROR:wayland_event_watcher.cc(36)] libwayland: wl_surface@31: error 0: gtk_shell::get_gtk_surface already requested
```

## Troubleshooting

I cleared `~/.config/{Joplin,joplin-desktop}` directories and Joplin will launch correctly and natively on wayland, but without window decoration, so the earlier suggest of adding `--enable-features=WaylandWindowDecorations` is still valid and necessary. Nevertheless, the following error message is shown:

```
[47:0416/184045.049593:ERROR:gpu_init.cc(481)] Passthrough is not supported, GL is egl, ANGLE is
```

While this seems harmless, there are quirky behaviours that I identified to be relevant to the crashes above, for example if the default zoom level is change or if the theme is changed, Joplin might not launch again, with the following error:

```
[2:0416/184358.984281:ERROR:wayland_event_watcher.cc(36)] libwayland: wl_surface@31: error 0: gtk_shell::get_gtk_surface already requested
```

The remedy is to launch under Xwayland, which will launch an empty window that needs to be closed. Subsequent attempts to launch under Xwayland will work, but not for Wayland unless relevant options are reverted. This behaviour is observed if tray icon is not enabled (else it will cause the application to try minimising to tray and introduce more complications as tray icon is also broken, which is the cause of the line `[2:0416/150627.900273:ERROR:browser_main_loop.cc(271)] Gtk: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed`).

## Conclusion

Joplin does not have explicit support for Wayland and there are still open issues in their repo regarding Wayland support. I don't think it is ready for Wayland yet with these constant crashes. While launching it under Xwayland also appears to be buggy with occasional reproducible crashes, it is relatively more stable with a fixed set of options. I would recommend reverting this change until more testing has been done especially on the major DEs.
