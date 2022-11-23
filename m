From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Wed, 23 Nov 2022 18:53:27 +0000
Message-ID: <201951.c1325524054@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1325524054
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `noto-fonts-latin` is confusing *since* it also contains cyrillic and greek alphabet. what do you think about `noto-fonts-basic` like FreeBSD, or `noto-fonts-minimal`?

Alright, `noto-fonts-basic` or maybe `noto-fonts-common`.

>  splitting the fonts up in one font for each script is an upstream decision we should respect

The one-script-per-file format was basically chosen for convenience - Google only has to update one file when doing font updates, and it's  a 1-1 map with source files. Google has acknowledged this format is somewhat unwieldy for end users and there have been at least two Google-originated proposals to fix it (although neither has really been pushed by Google AFAICT):

* Merge the fonts into a few big groups (Historic, Southeast Asian, etc.), mentioned as a goal [here](https://github.com/notofonts/noto-fonts/issues/13) in 2013. Google implemented this in a [script](https://github.com/googlefonts/nototools/blob/main/nototools/merge_noto.py), which apparently is broken. But there is a [3rd party](https://github.com/satbyy/go-noto-universal) that has fixed it and provides 7 merged regional fonts.
* The fontconfig merge config method like I mentioned, this is discussed in an [open bug](https://github.com/notofonts/notobuilder/issues/13) that mentions providing such a fontconfig for distros. Admittedly no distro I know of uses such a fontconfig, but it was at least proposed by a (former) Google employee. 

> font programs (particulary, libfontconfig) can't handle fonts with a large number of symbols 

Yeah, there is a hard limit of 64K symbols in the font format, that Noto exceeds by like 5x (CJK alone is up at the limit). But messing with fontconfig doesn't create a font with an absurd number of symbols. Rather, it creates a lot of fonts with the same name and different version numbers ([FONTVERSION](https://lists.freedesktop.org/archives/fontconfig/2022-January/006860.html) allows specifying the sort order of identical fonts). Most programs only display one entry for all these seemingly-identical fonts, and the font fallback works properly to display all the characters. 

> Inkscape

Well, there is an [open Inkscape bug](https://gitlab.com/inkscape/inbox/-/issues/7797) to make font choosing with Noto easier. Other projects have made headway - LibreOffice has [proposed](https://design.blog.documentfoundation.org/2018/02/18/improvements-font-listing/) various designs (but not implemented any AFAICT), and GTK4 has implemented a [search by language](https://blog.gtk.org/2022/09/19/inside-the-gtk-font-chooser/) feature that filters out the majority of Noto fonts. So this problem could solve itself (or is arguably a minor annoyance at best).
