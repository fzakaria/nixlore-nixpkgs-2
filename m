From: "hugopl" <hugopl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 29 Jul 2023 00:57:12 +0000
Message-ID: <244326.rc1278198825@nixpkgs.nixlore.dev>
In-Reply-To: <244326.patch.b90555efe6e5@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.patch.b90555efe6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1278198825
X-GitHub-Login: hugopl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/patches/make.patch b/pkgs/applications/misc/rtfm/patches/make.patch
> @@ -0,0 +1,30 @@
> [...]
> ++	cp -r data/Gtk4.docset $(DESTDIR)$(PREFIX)/share/rtfm/docsets/
> + 	# License
> + 	install -D -m0644 LICENSE $(DESTDIR)$(PREFIX)/share/licenses/rtfm/LICENSE
> + 	# Changelog
> + 	install -D -m0644 CHANGELOG.md $(DESTDIR)$(PREFIX)/share/doc/rtfm/CHANGELOG.md
> + 	gzip -9fn $(DESTDIR)$(PREFIX)/share/doc/rtfm/CHANGELOG.md
> ++	gtk4-update-icon-cache --ignore-theme-index $(PREFIX)/share/icons/hicolor
> ++	glib-compile-schemas $(DESTDIR)$(PREFIX)/share/glib-2.0/schemas

I can't add this upstream or it will break ArchLinux package.
