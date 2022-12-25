From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Sun, 25 Dec 2022 22:13:25 +0000
Message-ID: <207534.r1229779621@nixpkgs.nixlore.dev>
In-Reply-To: <207534@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#pullrequestreview-1229779621
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for looking into continuing the Lomiri stuff :smile:! Some feedback on the Mir packaging here:

It's not of a high priority but there may be some docs that could be built:
```
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE) (Required is at least version "1.8.0")
```
Some more patching seems to be needed:
```
[ 27%] Generating drm-formats
grep: /var/empty/include/libdrm/drm_fourcc.h: No such file or directory
[ 28%] Generating drm-formats-big-endian
grep: /var/empty/include/libdrm/drm_fourcc.h: No such file or directory
```
I think these paths here need to be patched to go somewhere into `libdrm`: https://github.com/MirServer/mir/blob/2a130a264fb68188ea6ea699744e32ab7b25432c/src/platform/graphics/CMakeLists.txt#L51-L95. Trying to run the demos errors on some DRM stuff for me, might be related to this.
```
-- Installing: /nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/lib/mir/server-platform/graphics-gbm-kms.so.20
-- Set runtime path of "/nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/lib/mir/server-platform/graphics-gbm-kms.so.20" to ""
-- Installing: /nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/lib/mir/server-platform/server-x11.so.20
-- Installing: /nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/lib/mir/server-platform/graphics-eglstream-kms.so.20
-- Installing: /nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/lib/mir/server-platform/graphics-wayland.so.20
-- Installing: /nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/lib/mir/server-platform/input-evdev.so.8
```
```
[2022-12-25 23:06:34.802902] <information> mircommon: Loading modules from: /nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0//nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/lib/mir/server-platform
[2022-12-25 23:06:34.803228] <information> mircommon: Loading module: /nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0//nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/lib/mir/server-platform/graphics-gbm-kms.so.20
[2022-12-25 23:06:34.803422] <information> mircommon: Loading module: /nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0//nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/lib/mir/server-platform/server-x11.so.20
[2022-12-25 23:06:34.803509] <information> mircommon: Loading module: /nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0//nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/lib/mir/server-platform/graphics-eglstream-kms.so.20
[2022-12-25 23:06:34.803581] <information> mircommon: Loading module: /nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0//nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/lib/mir/server-platform/graphics-wayland.so.20
[2022-12-25 23:06:34.803644] <information> mircommon: Loading module: /nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0//nix/store/rq0nihx42jqc7sc7dw4gm99y0h15ak40-mir-2.10.0/lib/mir/server-platform/input-evdev.so.8
```
Not sure where this needs to be patched but `/nix/store/.../nix/store/...`-y paths look like something's broken.
