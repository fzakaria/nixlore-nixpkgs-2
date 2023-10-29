From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Sun, 29 Oct 2023 16:43:37 +0000
Message-ID: <197188.c1784163394@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1784163394
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just wanted to say, that my theming-issue was not fixed with 2fedbba (performance is fine now) and that I can circumvent the theming problem by running:

```bash
nautilus -q
env GTK_THEME=Arc-Dark nautilus   # (or any other name of an installed gtk theme)
```

Following message from nautilus in terminal might be related:
```
(org.gnome.Nautilus:271638): Adwaita-WARNING **: 22:08:04.440: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
```

alternate workaround: in `dconf-editor` set `org.gnome.desktop.interface color-scheme` to `prefer-dark` and `gtk-theme` to the theme's name.
