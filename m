From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: Could not find qmake spec 'linux-g++'
Date: Sun, 14 Aug 2022 15:56:40 +0000
Message-ID: <186599.c1214405360@nixpkgs.nixlore.dev>
In-Reply-To: <186599@nixpkgs.nixlore.dev>
References: <186599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186599#issuecomment-1214405360
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to try porting [qmake-hook.sh](https://github.com/NixOS/nixpkgs/blob/452ed1591cd36c85999885478815868a5ef5afa4/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh) for qt5.

Maybe `QMAKEPATH` is the trick? `qmakeFlags` looks innocent.

It reads
```
In a features directory residing within a mkspecs directory. mkspecs directories can be located beneath any of the directories listed in the QMAKEPATH environment variable that contains a list of directories delimited by the platform's path list separator. For example: $QMAKEPATH/mkspecs/<features>.
```
in https://doc.qt.io/qt-6/qmake-advanced-usage.html
