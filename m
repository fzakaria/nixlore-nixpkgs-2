From: "jmininger" <jmininger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adobe-reader (acroreader) fails with `libgdk_pixbuf_xlib-2.0.so.0: cannot open shared object file`
Date: Sun, 30 Aug 2020 18:47:11 +0000
Message-ID: <96683.c683455818@nixpkgs.nixlore.dev>
In-Reply-To: <96683@nixpkgs.nixlore.dev>
References: <96683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96683#issuecomment-683455818
X-GitHub-Login: jmininger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, so that got it up and running (which is good enough for me), but it still is spewing errors of the sort below, so i am hesitant to upstream anything.
```                                                                                                                                                                                                                                                                                                                                                       (acroread:9424): GdkPixbuf-WARNING **: 14:37:11.611: Error loading XPM image loader: Unable to load image-loading module: /nix/store/dkxblfvqjwyrlis0f21fcdbszgic90yv-gdk-pixbuf-2.40.0/lib/gd
k-pixbuf-2.0/2.10.0/loaders/libpixbufloader-xpm.so: /nix/store/dkxblfvqjwyrlis0f21fcdbszgic90yv-gdk-pixbuf-2.40.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-xpm.so: wrong ELF class: E
LFCLASS64                                                                                                                                                                                     
                                                                                                                                                                                              
(acroread:9424): GdkPixbuf-WARNING **: 14:37:11.611: Error loading XPM image loader: Unable to load image-loading module: /nix/store/dkxblfvqjwyrlis0f21fcdbszgic90yv-gdk-pixbuf-2.40.0/lib/gd
k-pixbuf-2.0/2.10.0/loaders/libpixbufloader-xpm.so: /nix/store/dkxblfvqjwyrlis0f21fcdbszgic90yv-gdk-pixbuf-2.40.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-xpm.so: wrong ELF class: E
LFCLASS64                                                                                                                                                                                     

(acroread:9424): GdkPixbuf-WARNING **: 14:37:11.611: Error loading XPM image loader: Unable to load image-loading module: /nix/store/dkxblfvqjwyrlis0f21fcdbszgic90yv-gdk-pixbuf-2.40.0/lib/gd
k-pixbuf-2.0/2.10.0/loaders/libpixbufloader-xpm.so: /nix/store/dkxblfvqjwyrlis0f21fcdbszgic90yv-gdk-pixbuf-2.40.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-xpm.so: wrong ELF class: E
LFCLASS64                                                                                                                                                                                     
                                                                                                                                                                                              
(acroread:9424): GLib-GObject-CRITICAL **: 14:37:11.611: g_object_ref: assertion 'G_IS_OBJECT (object)' failed                                                                                
                                                                                                                                                                                              
(acroread:9424): GLib-GObject-CRITICAL **: 14:37:11.611: g_object_ref: assertion 'G_IS_OBJECT (object)' failed                                                                                
                                                                                                                                                                                              
(acroread:9424): GLib-GObject-CRITICAL **: 14:37:11.611: g_object_ref: assertion 'G_IS_OBJECT (object)' failed                                                                                
                                                                                                                                                                                              
(acroread:9424): GLib-GObject-CRITICAL **: 14:37:11.611: g_object_unref: assertion 'G_IS_OBJECT (object)' failed                                                                              
                                                                                                                                                                                              
(acroread:9424): GLib-GObject-CRITICAL **: 14:37:11.611: g_object_unref: assertion 'G_IS_OBJECT (object)' failed                                                                              
                                                                                                                                                                                              
(acroread:9424): GLib-GObject-CRITICAL **: 14:37:11.612: g_object_unref: assertion 'G_IS_OBJECT (object)' failed                                                                              
                                                                                                                                                                                              
(acroread:9424): Gdk-CRITICAL **: 14:37:11.612: IA__gdk_window_set_icon_list: assertion 'GDK_IS_PIXBUF (pixbuf)' failed                                                                       
```
