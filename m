From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 3.4.8 -> 3.5.2
Date: Fri, 25 Feb 2022 18:02:41 +0000
Message-ID: <158191.rc814982558@nixpkgs.nixlore.dev>
In-Reply-To: <158191.rc814899335@nixpkgs.nixlore.dev>
References: <158191@nixpkgs.nixlore.dev> <158191.rc814899335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158191#discussion_r814982558
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix
> @@ -27,6 +28,7 @@ stdenv.mkDerivation {
>      openh264 usrsctp libevent libvpx
>      libX11 libXtst libXcomposite libXdamage libXext libXrender libXrandr libXi
>      glib abseil-cpp pcre util-linuxMinimal libselinux libsepol pipewire
> +    mesa valgrind libepoxy libglvnd

It seems like `valgrind` was added here by mistake, because I can't remember adding it. `mesa` and `libepoxy` are from [wiki](https://github.com/telegramdesktop/tdesktop/wiki/The-Packaged-Building-Mode), `libglvnd` fixes the following `tg_owt` compilation error 
```
/nix/store/ky80nbab7nvdmq3glxmj4x30mqcfjnap-libepoxy-1.5.9-dev/include/epoxy/egl_generated.h:11:10: fatal error: EGL/eglplatform.h: No such file or directory
   11 | #include "EGL/eglplatform.h"
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
```
