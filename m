From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Sun, 16 Aug 2020 16:38:04 +0000
Message-ID: <95412.c674548540@nixpkgs.nixlore.dev>
In-Reply-To: <95412@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#issuecomment-674548540
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli 

I get this weird error doing build regarding "make install":

> -- Install configuration: "Release"
> -- Installing: /nix/store/94xqbvpvr10srsygydjbwj61kvb8238x-appmenu-gtk-module-0.7.3.2/share/glib-2.0/schemas/org.appmenu.gtk-module.gschema.xml
> -- Compiling GSettings schemas
> -- Installing: /nix/store/94xqbvpvr10srsygydjbwj61kvb8238x-appmenu-gtk-module-0.7.3.2/lib/pkgconfig/appmenu-gtk3-parser.pc
> -- Installing: /nix/store/94xqbvpvr10srsygydjbwj61kvb8238x-appmenu-gtk-module-0.7.3.2/lib/libappmenu-gtk3-parser.so.0
> -- Installing: /nix/store/94xqbvpvr10srsygydjbwj61kvb8238x-appmenu-gtk-module-0.7.3.2/lib/libappmenu-gtk3-parser.so
> -- Installing: /nix/store/94xqbvpvr10srsygydjbwj61kvb8238x-appmenu-gtk-module-0.7.3.2/include/appmenu-gtk-parser/appmenu-gtk-parser.h
> -- Installing: /nix/store/94xqbvpvr10srsygydjbwj61kvb8238x-appmenu-gtk-module-0.7.3.2/include/appmenu-gtk-parser/appmenu-gtk-menu-shell.h
> -- Installing: /nix/store/94xqbvpvr10srsygydjbwj61kvb8238x-appmenu-gtk-module-0.7.3.2/include/appmenu-gtk-parser/appmenu-gtk-action-group.h
> CMake Error at src/cmake_install.cmake:60 (file):
>   file cannot create directory:
>   /nix/store/jh3g99wnj2k7gcr8mh8cgz1jhs16br3s-gtk+3-3.24.21/lib/gtk-3.0/modules.
>   Maybe need administrative privileges.
> Call Stack (most recent call first):
>   cmake_install.cmake:49 (include)
> 
> 
> make: *** [Makefile:105: install] Error 1
> builder for '/nix/store/hb6wkqch2f4fnm5lcvrv7l025m8xfcyk-appmenu-gtk-module-0.7.3.2.drv' failed with exit code 2
> cannot build derivation '/nix/store/3m1v0zh5rn9i5axnq61n3zfpdiv888i5-system-path.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/lcka3p95xjns9i7d5lkk6zxzbg5axf6i-nixos-system-louis-t25-20.09.git.e527bcd4615M.drv': 1 dependencies couldn't be built
> error: build of '/nix/store/lcka3p95xjns9i7d5lkk6zxzbg5axf6i-nixos-system-louis-t25-20.09.git.e527bcd4615M.drv' failed
> 

I can't get my head around why it's trying to write to a nix store of another package:  /nix/store/jh3g99wnj2k7gcr8mh8cgz1jhs16br3s-gtk+3-3.24.21/lib/gtk-3.0/modules.

Changing "make install" to "make install DESTDIR=output makes it write to "output/nix/store/jh3g99wnj2k7gcr8mh8cgz1jhs16br3s-gtk+3-3.24.21/lib/gtk-3.0/modules" - "make install DESTDIR=./output" gives "./output/nix/store/jh3g99wnj2k7gcr8mh8cgz1jhs16br3s-gtk+3-3.24.21/lib/gtk-3.0/modules" and "make install DESTDIR=$out"  gives "/nix/store/b2avnc099m93zsmhlfckdg6303a70nqp-appmenu-gtk-module-0.7.3.2/nix/store/jh3g99wnj2k7gcr8mh8cgz1jhs16br3s-gtk+3-3.24.21/lib/gtk-3.0/modules"
