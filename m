From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper rewrite
Date: Thu, 02 Mar 2023 15:51:34 +0000
Message-ID: <219166.c1452093437@nixpkgs.nixlore.dev>
In-Reply-To: <219166@nixpkgs.nixlore.dev>
References: <219166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219166#issuecomment-1452093437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but if this is a list that needs maintaining

Theoretically it does require maintenance, but I'm not sure practically it will. For instance now, opening the wrapped executable  in a text editor shows:

```
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:


makeCWrapper '/nix/store/7ykydc4m2akw8pnliba2nqsqmi1994xp-libreoffice-7.3.7.2/bin/.soffice-wrapped' \
    --inherit-argv0 \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/sarmffgvwncpdhgzrn631285f54wkpgy-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/sarmffgvwncpdhgzrn631285f54wkpgy-dconf-0.40.0-lib/lib/gio/modules' \
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/9vn32f9zhg0v5qkxvb09bkznrkdjv6lw-librsvg-2.55.1/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/66mzgzydwls5h28kcnzrnjps054xdcgi-gsettings-desktop-schemas-43.0/share/gsettings-schemas/gsettings-desktop-schemas-43.0:/nix/store/0z70flbcxfvkp3qap9jdbi6mjjadwwkx-gtk+3-3.24.36/share/gsettings-schemas/gtk+3-3.24.36' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/7ykydc4m2akw8pnliba2nqsqmi1994xp-libreoffice-7.3.7.2/share' \
    --prefix 'GST_PLUGIN_SYSTEM_PATH_1_0' ':' '/nix/store/vlsjrglavg7xhrc7dn7ssxs7cnlg9jhr-gst-libav-1.20.3/lib/gstreamer-1.0:/nix/store/nfsb9n33mlb9hkyhnhsp14zdwfmzq3p2-gst-plugins-bad-1.20.3/lib/gstreamer-1.0:/nix/store/7sqcp998g235mw6dmw87i6lw28ch5fp1-gstreamer-1.20.3/lib/gstreamer-1.0:/nix/store/bam6j63fzcyq0sk9sw6xb3f9xizlq0pk-gst-plugins-base-1.20.3/lib/gstreamer-1.0:/nix/store/qbi6j713iaiachpnh815x4p539v7bhkw-gst-plugins-good-1.20.3/lib/gstreamer-1.0:/nix/store/dc0wgfa8402zfkgq3c0krj0xky90zcz2-gst-plugins-ugly-1.20.3/lib/gstreamer-1.0:/nix/store/vlsjrglavg7xhrc7dn7ssxs7cnlg9jhr-gst-libav-1.20.3/lib/gstreamer-1.0:/nix/store/nfsb9n33mlb9hkyhnhsp14zdwfmzq3p2-gst-plugins-bad-1.20.3/lib/gstreamer-1.0:/nix/store/7sqcp998g235mw6dmw87i6lw28ch5fp1-gstreamer-1.20.3/lib/gstreamer-1.0:/nix/store/bam6j63fzcyq0sk9sw6xb3f9xizlq0pk-gst-plugins-base-1.20.3/lib/gstreamer-1.0:/nix/store/qbi6j713iaiachpnh815x4p539v7bhkw-gst-plugins-good-1.20.3/lib/gstreamer-1.0:/nix/store/dc0wgfa8402zfkgq3c0krj0xky90zcz2-gst-plugins-ugly-1.20.3/lib/gstreamer-1.0' \
    --set-default 'JAVA_HOME' '/nix/store/jkv8vb24ab371hlsp55fj953kwh01m8n-openjdk-17.0.6+10'
```

And the list of dependencies there seem pretty stable to me. In the worst case, we need to rebuild the wrapper, which takes only a few seconds.
