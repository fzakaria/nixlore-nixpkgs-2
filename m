From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses-5's symlink approach to providing libtinfo.so is broken
Date: Tue, 28 Nov 2023 02:58:14 +0000
Message-ID: <89769.c1828985624@nixpkgs.nixlore.dev>
In-Reply-To: <89769@nixpkgs.nixlore.dev>
References: <89769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89769#issuecomment-1828985624
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mirror/ncurses/blob/87c2c84cbd2332d6d94b12a1dcaf12ad1a51a938/INSTALL#L791-L798

>     --enable-widec
> 	Compile with wide-character code.  This makes a different version of
> 	the libraries (e.g., libncursesw.so), which stores characters as
> 	wide-characters,
> 
> 	NOTE: applications compiled with this configuration are not compatible
> 	with those built for 8-bit characters.  **You cannot simply make a
> 	symbolic link to equate libncurses.so with libncursesw.so**

https://github.com/mirror/ncurses/blob/87c2c84cbd2332d6d94b12a1dcaf12ad1a51a938/INSTALL#L1248-L1253

> 	If an option value is given, that overrides the name of the terminfo
> 	library.  For instance, if the wide-character version is built, the
> 	terminfo library would be named libtinfow.  But the libtinfow interface
> 	is upward compatible from libtinfo, so it would be possible to overlay
> 	libtinfo.so with a "wide" version of libtinfow.so by renaming it with
> 	this option.


Looks like the current setup is quite broken since it assumes it's safe to symlink all the non-unicode libraries to the unicode variant.

It looks like it's only safe for libtinfo.so to be a link to libtinfow.so (or a dynamic linker script after that change is implemented), but libncurses.so never should have been a link to libncursesw.so.

The incorrect links were introduced in https://github.com/NixOS/nixpkgs/commit/5a89a87cc575f0d8b9f6cc20e8203c18ac30a8c0. Prior to this commit linker scripts were used which might still be wrong when they're providing ncurses with ncursesw.
