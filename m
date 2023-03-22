From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gajim: No emojis
Date: Wed, 22 Mar 2023 04:26:36 +0000
Message-ID: <222438.c1478902671@nixpkgs.nixlore.dev>
In-Reply-To: <222438@nixpkgs.nixlore.dev>
References: <222438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222438#issuecomment-1478902671
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin no, i can't click there.

it works in the flathub version

![Screenshot from 2023-03-22 05-29-25](https://user-images.githubusercontent.com/91113/226802616-96d815db-929f-4655-8887-fcbf46494d3a.png)

>For Gajim on Linux and Windows (and soon for MacOS as well), emojis are handled by GTK.

Source: https://dev.gajim.org/gajim/gajim/-/issues/11001


```python
def try_load_raw_emoji_data(locale: str) -> Optional[GLib.Bytes]:
    # Sources of emoji data can be found at:
    # https://gitlab.gnome.org/GNOME/gtk/-/tree/main/gtk/emoji
    emoji_data_resource = f'/org/gtk/libgtk/emoji/{locale}.data'
```

https://dev.gajim.org/gajim/gajim/-/blob/master/gajim/gtk/emoji_data_gtk.py#L97

```python
    # some distribution do not register locale emoji resources, so let's do it
    try:
        res = Gio.resource_load(f'/usr/share/gtk-3.0/emoji/{locale}.gresource')
```

i have

```
[davidak@gaming:~]$ ll /var/run/current-system/sw/share/gtk-3.0/emoji/
total 452
-r--r--r-- 1 root root 131515 Jan  1  1970 de.gresource
-r--r--r-- 1 root root 117840 Jan  1  1970 es.gresource
-r--r--r-- 1 root root 106508 Jan  1  1970 fr.gresource
-r--r--r-- 1 root root  96516 Jan  1  1970 zh.gresource
```

the files are coming from `/nix/store/qlr50zihdb0g1ngm6vi5m3r5qldi22v2-gtk+3-3.24.35/share/gtk-3.0`. why is en missing?

https://gitlab.gnome.org/GNOME/gtk/-/tree/3.24.35/gtk/emoji

i built gtk3 and did not see a related error

```
[168/1203] Generating gtk/de_gresource with a custom command
[169/1203] Generating gtk/fr_gresource with a custom command
[170/1203] Generating gtk/es_gresource with a custom command
[171/1203] Generating gtk/zh_gresource with a custom command

...

Installing gtk/de.gresource to /nix/store/j3irf2yvy357qhgknkdzl9xkvvivnn92-gtk+3-3.24.36/share/gtk-3.0/emoji
Installing gtk/fr.gresource to /nix/store/j3irf2yvy357qhgknkdzl9xkvvivnn92-gtk+3-3.24.36/share/gtk-3.0/emoji
Installing gtk/es.gresource to /nix/store/j3irf2yvy357qhgknkdzl9xkvvivnn92-gtk+3-3.24.36/share/gtk-3.0/emoji
Installing gtk/zh.gresource to /nix/store/j3irf2yvy357qhgknkdzl9xkvvivnn92-gtk+3-3.24.36/share/gtk-3.0/emoji
```


terminal output:

```
03/22/2023 05:43:14 (I) gajim.gtk.emoji_data_gtk   Loading emoji data; application locale is en_US
03/22/2023 05:43:14 (D) gajim.gtk.emoji_data_gtk   Trying locales ['en_US', 'en']
03/22/2023 05:43:14 (I) gajim.gtk.emoji_data_gtk   Loading emoji data resource for locale en_US failed: g-resource-error-quark: The resource at “/org/gtk/libgtk/emoji/en_US.data” does not exist (0)
03/22/2023 05:43:14 (I) gajim.gtk.emoji_data_gtk   Loaded emoji data resource for locale en
03/22/2023 05:43:14 (D) gajim.gtk.emoji_data_gtk   Null codepoint for short name "light skin tone", found U+1F3FB
03/22/2023 05:43:14 (D) gajim.gtk.emoji_data_gtk   Null codepoint for short name "medium-light skin tone", found U+1F3FC
03/22/2023 05:43:14 (D) gajim.gtk.emoji_data_gtk   Null codepoint for short name "medium skin tone", found U+1F3FD
03/22/2023 05:43:14 (D) gajim.gtk.emoji_data_gtk   Null codepoint for short name "medium-dark skin tone", found U+1F3FE
03/22/2023 05:43:14 (D) gajim.gtk.emoji_data_gtk   Null codepoint for short name "dark skin tone", found U+1F3FF
```
