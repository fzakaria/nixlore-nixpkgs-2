From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nheko: add QT_PLUGIN_PATH for embedded video/audio
Date: Sat, 19 Feb 2022 18:43:03 +0000
Message-ID: <160935.patch.7d263dcde87d@nixpkgs.nixlore.dev>
In-Reply-To: <160935@nixpkgs.nixlore.dev>
References: <160935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160935/commits/7d263dcde87d83b13da95698f1d720bfe933cbe0
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, nheko can't play embedded media. This fixes it.
---
 .../networking/instant-messengers/nheko/default.nix          | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index bee1f7cf2891..c8ad23f975ce 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -81,7 +81,10 @@ mkDerivation rec {
 
   preFixup = lib.optionalString voipSupport ''
     # add gstreamer plugins path to the wrapper
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+    qtWrapperArgs+=( \
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0") \
+      --prefix QT_PLUGIN_PATH : ${lib.makeSearchPath "/lib/qt5/plugins" [ qtbase ]} \
+    )
   '';
 
   meta = with lib; {
