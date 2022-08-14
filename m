From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sun, 14 Aug 2022 18:28:49 +0000
Message-ID: <186689.c1214427425@nixpkgs.nixlore.dev>
In-Reply-To: <186689@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#issuecomment-1214427425
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost working, PyQt6's QML bindings aren't building due to:
```
g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_QML_LIB -DQT_QMLINTEGRATION_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I../>
  cfgtest_QtQml.cpp:1:10: fatal error: qjsengine.h: No such file or directory
      1 | #include <qjsengine.h>
        |          ^~~~~~~~~~~~~
```
This does work in #177530, but that is way more complicated since it uses qmake2cmake.

Hoping to find a fix which works with my simple approach and stays close to the upstream build.
