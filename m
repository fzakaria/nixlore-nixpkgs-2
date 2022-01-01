From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calamares: fix module functionality
Date: Sat, 01 Jan 2022 09:46:11 +0000
Message-ID: <151508.rc777096969@nixpkgs.nixlore.dev>
In-Reply-To: <151508.patch.ac01b627811e@nixpkgs.nixlore.dev>
References: <151508@nixpkgs.nixlore.dev> <151508.patch.ac01b627811e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151508#discussion_r777096969
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
> @@ -37,10 +37,14 @@ mkDerivation rec {
> [...]
> +        -i src/modules/locale/Tests.cpp \
> +        -i src/libcalamares/locale/TimeZone.cpp \
> +        -i src/libcalamares/locale/zone-extractor.py
>  
>      sed -e 's,/usr/share/X11/xkb/rules/base.lst,${xkeyboard_config}/share/X11/xkb/rules/base.lst,' \
> -        -i src/modules/keyboard/keyboardwidget/keyboardglobal.h
> +        -i src/modules/keyboard/keyboardwidget/keyboardglobal.cpp \
> +        -i src/modules/keyboard/layout-extractor.py

Not familiar with the codebase, but I think this file is *only* used to generate [`src/modules/keyboard/KeyboardData_p.cxxtr`](https://github.com/calamares/calamares/blob/calamares/src/modules/keyboard/KeyboardData_p.cxxtr) and I don't think we need to modify it and it actually tries to read `/usr/local/share/X11/xkb/rules/base.lst`.
