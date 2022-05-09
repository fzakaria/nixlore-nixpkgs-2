From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission-gtk: fixup build on darwin
Date: Mon, 09 May 2022 12:27:26 +0000
Message-ID: <172138.c1121034755@nixpkgs.nixlore.dev>
In-Reply-To: <172138@nixpkgs.nixlore.dev>
References: <172138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172138#issuecomment-1121034755
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The torrent functionality itself doesn't seem to work: opening a torrent file results in `** Message: 22:20:59.486: Skipping unknown torrent "/Users/uri/Downloads/Nixos Gnome 21.11.333 64bit ISO.torrent"`, and the torrent isn't added.
Opening a magnet link adds the torrent, but shows some errors:
```
(transmission-gtk:64646): Gtk-CRITICAL **: 22:24:38.316: gtk_icon_info_load_icon: assertion 'icon_info != NULL' failed
(transmission-gtk:64646): GLib-GObject-CRITICAL **: 22:24:38.316: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
(transmission-gtk:64646): GLib-GObject-CRITICAL **: 22:24:38.317: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
(transmission-gtk:64646): Gtk-CRITICAL **: 22:24:38.317: gtk_icon_info_load_icon: assertion 'icon_info != NULL' failed
(transmission-gtk:64646): GLib-GObject-CRITICAL **: 22:24:38.317: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
(transmission-gtk:64646): GLib-GObject-CRITICAL **: 22:24:38.320: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
```

and it doesn't seem to be downloading anything.
