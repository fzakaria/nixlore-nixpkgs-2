From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: re-add USE_SYSTEM_FREETYPE functionality
Date: Sun, 13 Aug 2023 06:40:46 +0000
Message-ID: <248753.c1676252199@nixpkgs.nixlore.dev>
In-Reply-To: <248753@nixpkgs.nixlore.dev>
References: <248753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248753#issuecomment-1676252199
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Thanks for investigating that! Let's add a `doCheck = false;` and write a comment that tests require a running x window system, and that we have a nixosTest instead.

On 13 August 2023 2:16:07 GMT+03:00, huantian ***@***.***> wrote:
>Hm that doesn't seem to work, it looks like the tests attempt to actually display a MuseScore window, which requires it to connect to the X server, which it cannot do. Running with `QT_DEBUG_PLUGINS=1` shows this:
>
>```
>...
>musescore> Got keys from plugin meta data ("xcb")
>musescore> QFactoryLoader::QFactoryLoader() checking directory path "/build/source/build/src/project/tests/platforms" ...
>musescore> loaded library "/nix/store/kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms/libqxcb.so"
>musescore> qt.qpa.xcb: could not connect to display
>musescore> qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
>musescore> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
>musescore> Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
>```
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/248753#issuecomment-1676139882
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
