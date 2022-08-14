From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapQtAppsHook wraps dylibs in macOS app bundles
Date: Sun, 14 Aug 2022 17:27:03 +0000
Message-ID: <186653.c1214419192@nixpkgs.nixlore.dev>
In-Reply-To: <186653@nixpkgs.nixlore.dev>
References: <186653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186653#issuecomment-1214419192
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't find any nix-built example aside from `communi`, but I don't have any reason to believe that it isn't the case.

Wouldn't it be better to just run the wrapper on the `/bin` equivalent inside app bundles instead?

https://github.com/NixOS/nixpkgs/blob/c4a0efdd5a728e20791b8d8d2f26f90ac228ee8d/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh#L79

All app bundles have their main executable in `Name.app/Contents/MacOS/Name`, maybe we could replace `"$prefix/Applications" "$prefix/"*.app` with something like `"$prefix/Applications/"*.app"/Contents/MacOS"` or just `*.app"/Contents/MacOS"`?
