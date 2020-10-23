From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.45.3 -> 1.47.0
Date: Fri, 23 Oct 2020 21:36:50 +0000
Message-ID: <101500.c715601251@nixpkgs.nixlore.dev>
In-Reply-To: <101500@nixpkgs.nixlore.dev>
References: <101500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101500#issuecomment-715601251
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look okay:

> (https://ftp.gnome.org/pub/GNOME/sources/pango/1.45/pango-1.45.4.news)
> Overview of changes in 1.45.4
> =============================
> - Fix build on Windows
> - Fix a pidgin crash
> - fc: Always reject unsupported font formats
> - coretext: Fix cairo scaling
> 
> 
> (https://ftp.gnome.org/pub/GNOME/sources/pango/1.45/pango-1.45.5.news)
> Overview of changes in 1.45.5
> =============================
> - Export pango_color_parse_with_alpha
> - Stop using hb-glib
> 
> 
> (https://ftp.gnome.org/pub/GNOME/sources/pango/1.46/pango-1.46.0.news)
> Overview of changes in 1.46.0
> =============================
> - Bump version to 1.46
> 
> 
> (https://ftp.gnome.org/pub/GNOME/sources/pango/1.46/pango-1.46.1.news)
> Overview of changes in 1.46.1
> =============================
> - Revert an unintentional PangoRenderer abi break in 1.46.0
> - Various small fixes
> 
> 
> (https://ftp.gnome.org/pub/GNOME/sources/pango/1.46/pango-1.46.2.news)
> Overview of changes in 1.46.2
> =============================
> - Fix pango_win32_font_map_load_font with falback families
> - Fix an assertion in pango_language_get_scripts
> - Fix a crash in get_items_log_attrs
> - Fix attribute iterators with overlapping attributes
> - Fix rendering of Emoji keycap sequences
> - ci: Run the testsuite under asan and fix all reported issues
> - build: Make libthai, cairo, xft, fontconfig, freetype
>   dependencies meson features
> 
> 
> (https://ftp.gnome.org/pub/GNOME/sources/pango/1.47/pango-1.47.0.news)
> Overview of changes in 1.47.0
> =============================
> - Add pango_language_get_preferred
> - Add pango_fc_font_get_languages
> - Sort faces of a family by slant and weight
> 

The only notable change seems to be https://gitlab.gnome.org/GNOME/pango/-/commit/98b3ff0b967c7ecb53e119e914d6e8cb65584ad3 in 1.45.5, which allows us to build harfbuzz without glib dependency but we do not need that.
