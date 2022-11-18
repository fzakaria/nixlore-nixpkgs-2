From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ibus: Do not force ibus input method module on GTK
Date: Fri, 18 Nov 2022 22:21:44 +0000
Message-ID: <201815.patch.460226e12c0f@nixpkgs.nixlore.dev>
In-Reply-To: <201815@nixpkgs.nixlore.dev>
References: <201815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201815/commits/460226e12c0f22b3b325615a36b427ac6ed52bb4
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment variable is meant for debugging and GTK should already choose the correct input method module automatically. For example, GTK 4 will use the `ibus` module on X11 and `wayland` module on Wayland.

It was introduced in f222abea4465e9fe62c49214c4c238e0d66bca35.

Other distros like [Ubuntu back in 2020](https://discourse.ubuntu.com/t/ibus-no-more-gtk-im-module-ibus/17727) recognised that setting this was not beneficial and instead lead to more issues, e.g. crashes in ibus.
---
 nixos/modules/i18n/input-method/ibus.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index 41b88e4088c0..a179fec0169e 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -63,7 +63,7 @@ in
         default = false;
         description = ''
           Use the Wayland input method frontend.
-          This doesn't set `GTK_IM_MODULE` and `QT_IM_MODULE` environment variables.
+          This doesn't set `QT_IM_MODULE` environment variable.
           See [Using Fcitx 5 on Wayland](https://fcitx-im.org/wiki/Using_Fcitx_5_on_Wayland#GTK_IM_MODULE).
         '';
       };
@@ -90,7 +90,6 @@ in
       XMODIFIERS = "@im=ibus";
     }
     // lib.optionalAttrs (!cfg.waylandFrontend) {
-      GTK_IM_MODULE = "ibus";
       QT_IM_MODULE = "ibus";
     };
 
