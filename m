From: =?utf-8?q?=C5=A0imon_Brandner?= <simon.bra.ag@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] viber: make Viber launch on Wayland (#243060)
Date: Thu, 13 Jul 2023 10:34:04 +0000
Message-ID: <243243.patch.dc8fa27d1102@nixpkgs.nixlore.dev>
In-Reply-To: <243243@nixpkgs.nixlore.dev>
References: <243243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243243/commits/dc8fa27d11021fa8f2016f363ce2c76b852662b9
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Šimon Brandner <simon.bra.ag@gmail.com>
---
 .../applications/networking/instant-messengers/viber/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
index 521e24360083..884bd0942db1 100644
--- a/pkgs/applications/networking/instant-messengers/viber/default.nix
+++ b/pkgs/applications/networking/instant-messengers/viber/default.nix
@@ -80,6 +80,7 @@ stdenv.mkDerivation {
 
     # qt.conf is not working, so override everything using environment variables
     wrapProgram $out/opt/viber/Viber \
+      --set QT_QPA_PLATFORM "xcb" \
       --set QT_PLUGIN_PATH "$out/opt/viber/plugins" \
       --set QT_XKB_CONFIG_ROOT "${xorg.xkeyboardconfig}/share/X11/xkb" \
       --set QTCOMPOSE "${xorg.libX11.out}/share/X11/locale" \
