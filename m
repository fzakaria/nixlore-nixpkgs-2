From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Mon, 27 Dec 2021 14:00:16 +0000
Message-ID: <152273.c1001582459@nixpkgs.nixlore.dev>
In-Reply-To: <152273@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#issuecomment-1001582459
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl that worked! thanks! now

this doesn't start even though I added libuuid
```
$ ./result/bin/audacity
./result/bin/audacity: error while loading shared libraries: lib-uuid.so: cannot open shared object file: No such file or directory
```

this one does, but has some issues like not finding ffmpeg...
```
$ ./result/audacity

(process:1087710): Gdk-CRITICAL **: 10:55:49.291: IA__gdk_screen_get_root_window: assertion 'GDK_IS_SCREEN (screen)' failed

(process:1087710): Gdk-CRITICAL **: 10:55:49.292: _gdk_pixmap_new: assertion '(drawable != NULL) || (depth != -1)' failed
./src/gtk/bitmap.cpp(827): assert ""IsOk()"" failed in ConvertToImage(): invalid bitmap
./src/common/image.cpp(2172): assert ""IsOk()"" failed in SetMaskColour(): invalid image
./src/common/image.cpp(2223): assert ""IsOk()"" failed in SetMask(): invalid image
./src/common/image.cpp(1853): assert ""IsOk()"" failed in GetWidth(): invalid image
./src/common/image.cpp(1860): assert ""IsOk()"" failed in GetHeight(): invalid image
./src/common/image.cpp(2112): assert ""IsOk()"" failed in GetAlpha(): invalid image
./src/common/image.cpp(2232): assert ""IsOk()"" failed in HasMask(): invalid image
./src/common/image.cpp(1986): assert ""IsOk()"" failed in GetData(): invalid image

(process:1087710): GdkPixbuf-CRITICAL **: 10:55:49.294: gdk_pixbuf_new_from_data: assertion 'data != NULL' failed

(process:1087710): Gdk-CRITICAL **: 10:55:49.294: IA__gdk_screen_get_root_window: assertion 'GDK_IS_SCREEN (screen)' failed

(process:1087710): Gdk-CRITICAL **: 10:55:49.294: IA__gdk_drawable_get_display: assertion 'GDK_IS_DRAWABLE (drawable)' failed

(process:1087710): Gdk-CRITICAL **: 10:55:49.294: IA__gdk_cursor_new_from_pixbuf: assertion 'GDK_IS_DISPLAY (display)' failed

(process:1087710): GLib-GObject-CRITICAL **: 10:55:49.295: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
```
