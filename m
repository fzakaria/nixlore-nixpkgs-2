From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update default.nix
Date: Sat, 19 Feb 2022 18:43:04 +0000
Message-ID: <160935.patch.f677449e4e4b@nixpkgs.nixlore.dev>
In-Reply-To: <160935@nixpkgs.nixlore.dev>
References: <160935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160935/commits/f677449e4e4b50603412c5b13dbc7257b7a503a7
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/nheko/default.nix           | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index c8ad23f975ce..eb183b260c7e 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -79,13 +79,13 @@ mkDerivation rec {
     "-DCOMPILE_QML=ON" # see https://github.com/Nheko-Reborn/nheko/issues/389
   ];
 
-  preFixup = lib.optionalString voipSupport ''
-    # add gstreamer plugins path to the wrapper
-    qtWrapperArgs+=( \
-      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0") \
-      --prefix QT_PLUGIN_PATH : ${lib.makeSearchPath "/lib/qt5/plugins" [ qtbase ]} \
-    )
-  '';
+  preFixup = ''
+      qtWrapperArgs+=(--prefix QT_PLUGIN_PATH : ${lib.makeSearchPath "/lib/qt5/plugins" [ qtbase ]})
+    ''
+    ++ lib.optionalString voipSupport ''
+      # add gstreamer plugins path to the wrapper
+      qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" )
+    '';
 
   meta = with lib; {
     description = "Desktop client for the Matrix protocol";
