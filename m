From: "cas1no" <44465831+cas1no@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viber: add 'QML2_IMPORT_PATH' to the wrap
Date: Sun, 01 Aug 2021 07:48:21 +0000
Message-ID: <132284.patch.29e7bc3d7d36@nixpkgs.nixlore.dev>
In-Reply-To: <132284@nixpkgs.nixlore.dev>
References: <132284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132284/commits/29e7bc3d7d36f9de08128626b72fee6b014f7e09
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3209d25fd2355dbb68bf231ee1c1b3b442d42e86)
---
 .../networking/instant-messengers/viber/default.nix            | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
index 7496063c58ee..b355ba5428b4 100644
--- a/pkgs/applications/networking/instant-messengers/viber/default.nix
+++ b/pkgs/applications/networking/instant-messengers/viber/default.nix
@@ -82,7 +82,8 @@ stdenv.mkDerivation {
     wrapProgram $out/opt/viber/Viber \
       --set QT_PLUGIN_PATH "$out/opt/viber/plugins" \
       --set QT_XKB_CONFIG_ROOT "${xorg.xkeyboardconfig}/share/X11/xkb" \
-      --set QTCOMPOSE "${xorg.libX11.out}/share/X11/locale"
+      --set QTCOMPOSE "${xorg.libX11.out}/share/X11/locale" \
+      --set QML2_IMPORT_PATH "$out/opt/viber/qml"
     ln -s $out/opt/viber/Viber $out/bin/viber
 
     mv $out/usr/share $out/share
