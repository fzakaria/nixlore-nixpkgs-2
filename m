From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons missing from Inkscape
Date: Tue, 28 Jul 2020 21:58:30 +0000
Message-ID: <94080.c665304826@nixpkgs.nixlore.dev>
In-Reply-To: <94080@nixpkgs.nixlore.dev>
References: <94080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94080#issuecomment-665304826
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Inkscape 0.92.5 (2060ec1f9f, 2020-04-08)
> 
> Oh, I vaguely recall having this same icon problem. I think it was fixed by globally installing an icon theme. A bad, unclean solution. But maybe this anecdote could help with debugging.
> 
> ```
> $ history 1203 | head
>  1203  nix-shell -p inkscape
>  1204  nix-env -iA nixos.gnome3.adwaita-icon-theme
> ```


$ inkscape

```
(process:38734): Gtk-WARNING **: 23:53:29.292: Locale not supported by C library.
	Using the fallback 'C' locale.

(inkscape:38734): Gtk-WARNING **: 23:53:29.301: Unable to locate theme engine in module_path: "adwaita",

(inkscape:38734): Gtk-WARNING **: 23:53:29.307: Unable to locate theme engine in module_path: "adwaita",
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
```

The error message is shown both before and after adding `gnome3.adwaita-icon-theme` to my `home.packages` list when I start Inkscape.

**EDIT:** The problem persist after I install the icon set by running `nix-env -iA nixpkgs.gnome3.adwaita-icon-theme`.
