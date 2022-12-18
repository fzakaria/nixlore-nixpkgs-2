From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlroots_0_16: init at 0.16
Date: Sun, 18 Dec 2022 02:28:00 +0000
Message-ID: <201453.c1356633769@nixpkgs.nixlore.dev>
In-Reply-To: <201453@nixpkgs.nixlore.dev>
References: <201453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201453#issuecomment-1356633769
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some of the buildInputs have to be propagated
```
cage> /nix/store/7ljfs5la0fwmkkiqii3sjnbcfc3vr4gn-wlroots-0.16.0/include/wlr/xwayland/xwayland.h:15:10: fatal error: xcb/xcb_icccm.h: No such file or directory
cage>    15 | #include <xcb/xcb_icccm.h>
cage>       |          ^~~~~~~~~~~~~~~~~
```
```
$ rg 'include(?!.*(wlr|sys)).+\/' --pcre2
xwayland/xwayland.h
14:#include <xcb/xcb.h>
15:#include <xcb/xcb_icccm.h>

types/wlr_keyboard.h
17:#include <xkbcommon/xkbcommon.h>

render/vulkan.h
12:#include <vulkan/vulkan_core.h>

render/gles2.h
12:#include <GLES2/gl2.h>

render/egl.h
21:#include <EGL/egl.h>
22:#include <EGL/eglext.h>
```
