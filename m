From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-desktop: add missing dependency xf86inputlibinput for mouse settings
Date: Wed, 15 Sep 2021 19:49:48 +0000
Message-ID: <137899.rc709524655@nixpkgs.nixlore.dev>
In-Reply-To: <137899.rc709344725@nixpkgs.nixlore.dev>
References: <137899@nixpkgs.nixlore.dev> <137899.rc709344725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137899#discussion_r709524655
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -42,12 +43,10 @@ mkDerivation {
>    CXXFLAGS = [
>      "-I${lib.getDev xorgserver}/include/xorg"
>      "-I${lib.getDev xf86inputsynaptics}/include/xorg"
> +    "-I${lib.getDev xf86inputevdev}/include/xorg"
> +    "-I${lib.getDev xf86inputlibinput}/include/xorg"

plasma-desktop seems to forget including evdev. We need a patch. I also upstream it: https://invent.kde.org/plasma/plasma-desktop/-/merge_requests/563

```diff
--- a/kcms/mouse/backends/x11.cmake
+++ b/kcms/mouse/backends/x11.cmake
@@ -15,6 +15,7 @@ set(backend_LIBS
     KF5::WindowSystem
     Qt::X11Extras
     PkgConfig::XORGLIBINPUT
+    PkgConfig::EVDEV
     X11::X11
     X11::Xi
     X11::Xcursor
```
