From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: build with Apple SDK 11.0, drop awful patches
Date: Sun, 17 Jul 2022 18:42:13 +0000
Message-ID: <181862.rc922880580@nixpkgs.nixlore.dev>
In-Reply-To: <181862.rc922871897@nixpkgs.nixlore.dev>
References: <181862@nixpkgs.nixlore.dev> <181862.rc922871897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181862#discussion_r922880580
X-GitHub-Login: K900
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

I'm pretty sure QMAKE_MAC_SDK_VERSION should be set here though? This block will only be entered if it's not.
