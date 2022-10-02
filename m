From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: enable cross-compilation for Windows
Date: Sun, 02 Oct 2022 15:21:50 +0000
Message-ID: <193972.rc985254787@nixpkgs.nixlore.dev>
In-Reply-To: <193972.patch.1654dc831cf6@nixpkgs.nixlore.dev>
References: <193972@nixpkgs.nixlore.dev> <193972.patch.1654dc831cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193972#discussion_r985254787
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/tzdata/0001-Add-exe-extension-for-MS-Windows-binaries.patch b/pkgs/data/misc/tzdata/0001-Add-exe-extension-for-MS-Windows-binaries.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -579,8 +579,8 @@ install:	all $(DATA) $(REDO) $(MANS)
> + 			-t '$(DESTDIR)$(TZDEFAULT)'
> + 		cp -f $(TABDATA) '$(DESTDIR)$(TZDIR)/.'
> + 		cp tzselect '$(DESTDIR)$(BINDIR)/.'
> +-		cp zdump '$(DESTDIR)$(ZDUMPDIR)/.'
> +-		cp zic '$(DESTDIR)$(ZICDIR)/.'
> ++		cp zdump.exe '$(DESTDIR)$(ZDUMPDIR)/.'
> ++		cp zic.exe '$(DESTDIR)$(ZICDIR)/.'

Patch is probably fine for now. Also it could be potentially converted to an upstream patch by adding a BINEXT flag like here and have the user set it: https://github.com/sifive/freedom-elf2hex/blob/master/Makefile#L4
