From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Fri, 24 Jun 2022 08:33:13 +0000
Message-ID: <177530.c1165338013@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1165338013
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UnboundLocalError was a bug in my patch for sip. fixed in my last force-push

now make cant find a qt header
```
  [ 65%] Building CXX object QtWebEngineCore/CMakeFiles/QtWebEngineCore.dir/sipQtWebEngineCoreQWebEngineSettings.cpp.o
  /build/PyQt6_WebEngine-6.3.0/sip/QtWebEngineCore/qwebenginecontextmenurequest.sip:26:10: fatal error: qwebenginecontextmenurequest.h: No such file or directory
     26 | #include <qwebenginecontextmenurequest.h>
```
looks like a bug in qmake2cmake

[build.log.2022-06-24.01-25-21.gz](https://github.com/NixOS/nixpkgs/files/8974574/build.log.2022-06-24.01-25-21.gz)

the file is in
/nix/store/*-qtwebengine-6.3.0-dev/include/QtWebEngineCore/qwebenginecontextmenurequest.h
```
  ./CMakeLists.txt:110 find_package(QT NAMES Qt5 Qt6 REQUIRED)
  ./CMakeLists.txt:111 find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS Core Gui WebEngineQuick WebEngineWidgets)
```
probably find_package is missing the component WebEngineCore

see my branch [pyqt6-cmake-webengine](https://github.com/milahu/nixpkgs/tree/pyqt6-cmake-webengine)

will fix this later today ...
