From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipscan: 3.7.3 -> 3.7.4
Date: Mon, 26 Apr 2021 15:13:52 +0000
Message-ID: <111112.c826920402@nixpkgs.nixlore.dev>
In-Reply-To: <111112@nixpkgs.nixlore.dev>
References: <111112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111112#issuecomment-826920402
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff i get a similar issue. maybe the GTK version mismatch is relevant here
```bash
[nix-shell:~/.cache/nixpkgs-review/pr-111112]$ ipscan 
***WARNING: GTK+ version too new (major mismatch)
***WARNING: SWT requires GTK 2.18.0
***WARNING: Detected: 2.24.32

(java:709853): GLib-GObject-WARNING **: 17:09:28.813: specified class size for type 'SwtTextRenderer' is smaller than the parent type's 'GtkCellRendererText' class size

(java:709853): GLib-GObject-WARNING **: 17:09:28.813: specified class size for type 'SwtPixbufRenderer' is smaller than the parent type's 'GtkCellRendererPixbuf' class size

(java:709853): GLib-GObject-WARNING **: 17:09:28.813: specified class size for type 'SwtToggleRenderer' is smaller than the parent type's 'GtkCellRendererToggle' class size

(Angry IP Scanner:709853): GLib-GObject-WARNING **: 17:09:28.883: cannot register existing type 'GtkWidget'

(Angry IP Scanner:709853): GLib-GObject-CRITICAL **: 17:09:28.883: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed

(Angry IP Scanner:709853): GLib-GObject-WARNING **: 17:09:28.884: cannot register existing type 'GtkBuildable'

(Angry IP Scanner:709853): GLib-GObject-CRITICAL **: 17:09:28.884: g_type_interface_add_prerequisite: assertion 'G_TYPE_IS_INTERFACE (interface_type)' failed

(Angry IP Scanner:709853): GLib-CRITICAL **: 17:09:28.884: g_once_init_leave: assertion 'result != 0' failed

(Angry IP Scanner:709853): GLib-GObject-CRITICAL **: 17:09:28.884: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed

(Angry IP Scanner:709853): Gtk-CRITICAL **: 17:09:28.884: IA__gtk_widget_get_window: assertion 'GTK_IS_WIDGET (widget)' failed

(Angry IP Scanner:709853): Gdk-WARNING **: 17:09:28.885: gdkdrawable-x11.c:952 drawable is not a pixmap or window

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.887: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_screen_get_system_colormap: assertion 'GDK_IS_SCREEN (screen)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): Gdk-CRITICAL **: 17:09:28.888: IA__gdk_colormap_alloc_colors: assertion 'GDK_IS_COLORMAP (colormap)' failed

(Angry IP Scanner:709853): GLib-GObject-WARNING **: 17:09:28.890: cannot register existing type 'GtkWidget'

(Angry IP Scanner:709853): GLib-GObject-CRITICAL **: 17:09:28.890: g_type_add_interface_static: assertion 'G_TYPE_IS_INSTANTIATABLE (instance_type)' failed
```
