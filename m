From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram on Wayland doesnt use system cursor theme.
Date: Sun, 21 Aug 2022 15:43:34 +0000
Message-ID: <181176.c1221570222@nixpkgs.nixlore.dev>
In-Reply-To: <181176@nixpkgs.nixlore.dev>
References: <181176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181176#issuecomment-1221570222
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely an issue with Qt6, but I'm also at a loss what to do to fix this.

I noticed we had a patch for `Xcursor` on qt-5, could that be related? https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0007-qtbase-xcursor.patch (it even applies cleanly on qt-6)

Could anyone do a preliminary test by setting
```
export LD_LIBRARY_PATH=${xorg.libXcursor}/lib
```
