From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Thu, 14 Jul 2022 16:08:06 +0000
Message-ID: <177530.c1184627834@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1184627834
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sounds like a bug in the qt setup-hook.sh ...

2 bugs, fixed in #181465

pyqt6 should work now

i also tested qutebrowser-qt6 on wayland (plasma desktop)

edit:
current development branch is [pyqt6-cmake-devel-pyqt-apps](https://github.com/milahu/nixpkgs/tree/pyqt6-cmake-devel-pyqt-apps)
im working to automate the "qmake2cmake + cmake" build process
so it works either by

```nix
{
  nativeBuildInputs = [ qt6.qmake ];
```

or by calling `${qt6.qmake}/bin/qmake`
which is a wrapper around qmake2cmake + cmake
so that tools like pyqt-builder work (mostly) unpatched
(we just need to workaround some bugs in qmake2cmake)

to cleanup $PATH, i remove qmake from qt6.qtbase
by `cmakeFlags = [ "-DQT_FEATURE_qmake=OFF" ]`
and by moving the real qmake to a separate derivation
in `pkgs/development/libraries/qt-6/qmake_original`
