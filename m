From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Wed, 01 Sep 2021 04:40:51 +0000
Message-ID: <136101.c909878396@nixpkgs.nixlore.dev>
In-Reply-To: <136101@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#issuecomment-909878396
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About the patch: I can apply it if you insist, but for me, it looks like an overengineering. I don't think that "oni2Packages" category is needed: there will be only to packages there at best. Maybe only one.
>
> About Wayland: could you restart your computer and try running Oni2 with SDL_VIDEODRIVER being unset?
> I don't know why, but in my case Oni2 becomes utterly broken after the first run with `SDL_VIDEODRIVER` being set and does not react at any further attempts to fix the environment ­— even stops working in pure shell. Maybe something related to `/tmp/`...

I see. I might change it to use `inherit` instead of oni2Packages, if you'd prefer that.

For the sdl videodriver thing, It didn't successfully launched the binary, although It (finally) gave me the crash log.

I got `(Failure "NULL data at keyboard-layout-linux.c:60"):`, so I decided to go the the oni2 repo and check where it's failing. and there, I discovered some X11-specific things for getting the key input. Yes, it's crashing there. So I think we should mark wayland as broken.

remove oni2Packages & replace with inherit patch (this is a fixup patch, apply after applying the patch above)
```diff
From d1eb2460080f6d0c04faca525c1d5a6ee3b851d0 Mon Sep 17 00:00:00 2001
From: Zack A <boppy@nwcpz.com>
Date: Tue, 31 Aug 2021 22:12:45 -0700
Subject: [PATCH] oni2: remove unnecessary oni2Packages

---
 pkgs/top-level/all-packages.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea8c765deb0..c0919b79a93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3199,9 +3199,8 @@ with pkgs;
 
   optar = callPackage ../tools/graphics/optar {};
 
-  oni2Packages = recurseIntoAttrs (callPackage ../applications/editors/oni2/packages.nix { });
-
-  oni2 = oni2Packages.oni2;
+  inherit (recurseIntoAttrs (callPackage ../applications/editors/oni2/packages.nix { }))
+    oni2;
 
   obinskit = callPackage ../applications/misc/obinskit {};
 
-- 
2.32.0
```
direct X11 references in Oni2
```c
// Line 7-9
#include <X11/XKBlib.h>
#include <X11/Xutil.h>
#include <X11/extensions/XKBrules.h>

// Line 46-101
Display *xDisplay;
XIC xInputContext;
XIM xInputMethod;

CAMLprim value oni2_KeyboardLayoutInit() {
  CAMLparam0();

  xDisplay = XOpenDisplay("");
  if (xDisplay == NULL) {
    RAISE_NULL;
  }

  xInputMethod = XOpenIM(xDisplay, 0, 0, 0);
  if (xInputMethod == NULL) {
    RAISE_NULL;
  }
  
  XIMStyles *styles = NULL;
  XGetIMValues(xInputMethod, XNQueryInputStyle, &styles, NULL);
  if (styles == NULL) {
    RAISE_NULL;
  }

  XIMStyle bestMatchStyle = 0;
  for (int i = 0; i < styles->count_styles; i++) {
    XIMStyle thisStyle = styles->supported_styles[i];
    if (thisStyle == (XIMPreeditNothing | XIMStatusNothing)) {
      bestMatchStyle = thisStyle;
      break;
    }
  }

  XFree(styles);
  if (bestMatchStyle == 0) {
    RAISE_NULL;
  } 
  
  Window window;
  int revertTo;
  XGetInputFocus(xDisplay, &window, &revertTo);

  if (window != BadRequest) {
    xInputContext = XCreateIC(
      xInputMethod,
      XNInputStyle,
      bestMatchStyle,
      XNClientWindow,
      window,
      XNFocusWindow,
      window,
      NULL
    );
  }

  CAMLreturn(Val_unit);
}
```
