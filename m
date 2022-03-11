From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire_0_2: add -fcommon workaround
Date: Fri, 11 Mar 2022 17:48:13 +0000
Message-ID: <161185.c1065342528@nixpkgs.nixlore.dev>
In-Reply-To: <161185@nixpkgs.nixlore.dev>
References: <161185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161185#issuecomment-1065342528
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before we merge this: Does qtwebengine and qutebrowser still require pipewire 0.2? If not we could just drop it entirely.

I spent some time trying to do `s/pipewire_0_2/pipewire/` for `qtwebengine` and failed.

`qtwebengine` encodes explicit `pipewire` version in a few places:
1. in build system: `src/3rdparty/chromium/third_party/weston/src/pipewire/meson.build:            'libpipewire-0.2', 'libspa-0.1'`
2. In a dynamic loader: `src/3rdparty/chromium/third_party/webrtc/modules/desktop_capture/linux/base_capturer_pipewire.cc:const char kPipeWireLib[] = "libpipewire-0.2.so.1";`

[1.] Is probably easy to worlaround. [2.] is a bit worrying as the plugin extracts exported symbols and I did not follow closely if API changes are important.

As a result the build fails when using new `pipewire-0.3` as is:
```
qtwebengine> ../../3rdparty/chromium/third_party/webrtc/modules/desktop_capture/linux/base_capturer_pipewire.h:16:10: fatal error: pipewire/pipewire.h: No such file or directory
qtwebengine>    16 | #include <pipewire/pipewire.h>
qtwebengine>       |          ^~~~~~~~~~~~~~~~~~~~~
qtwebengine> compilation terminated.
```
AFAIU the closest upstream report related to `pipewire-0.3` is: https://bugreports.qt.io/browse/QTBUG-101505.
