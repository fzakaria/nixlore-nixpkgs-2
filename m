From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: build with Apple SDK 11.0, drop awful patches
Date: Sun, 17 Jul 2022 18:03:04 +0000
Message-ID: <181862.rc922876500@nixpkgs.nixlore.dev>
In-Reply-To: <181862.rc922871897@nixpkgs.nixlore.dev>
References: <181862@nixpkgs.nixlore.dev> <181862.rc922871897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181862#discussion_r922876500
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/qtwebengine-darwin-no-platform-check.patch b/pkgs/development/libraries/qt-5/5.15/qtwebengine-darwin-no-platform-check.patch
> @@ -1,37 +0,0 @@
> [...]
> -diff a/src/buildtools/config/mac_osx.pri b/src/buildtools/config/mac_osx.pri
> ---- a/src/buildtools/config/mac_osx.pri
> -+++ b/src/buildtools/config/mac_osx.pri
> -@@ -5,8 +5,6 @@ load(functions)
> - # otherwise query for it.
> - QMAKE_MAC_SDK_VERSION = $$eval(QMAKE_MAC_SDK.$${QMAKE_MAC_SDK}.SDKVersion)
> - isEmpty(QMAKE_MAC_SDK_VERSION) {
> --     QMAKE_MAC_SDK_VERSION = $$system("/usr/bin/xcodebuild -sdk $${QMAKE_MAC_SDK} -version SDKVersion 2>/dev/null")

We don't want to use impure XCode or Command Line Tools that provide xcodebuild (plus, those are not installed on Hydra and many users won't have them). Hence these patches are needed to fix the build system that is otherwise nailed to the Apple tools.
