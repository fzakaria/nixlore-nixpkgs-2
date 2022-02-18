From: "boogewooge" <56923667+boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nheko: add QT_PLUGIN_PATH for embedded video/audio
Date: Fri, 18 Feb 2022 10:18:53 +0000
Message-ID: <160597.patch.a665bc00baaf@nixpkgs.nixlore.dev>
In-Reply-To: <160597@nixpkgs.nixlore.dev>
References: <160597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160597/commits/a665bc00baaf9c178ba0e8db1bfeb369b12dfdaa
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, nheko can't play embedded video/audio. This fixes it.
---
 .../networking/instant-messengers/nheko/default.nix          | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index bee1f7cf2891..d5049b289718 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -81,7 +81,10 @@ mkDerivation rec {
 
   preFixup = lib.optionalString voipSupport ''
     # add gstreamer plugins path to the wrapper
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+    qtWrapperArgs+=( \
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0" \
+      --prefix QT_PLUGIN_PATH : ${lib.makeSearchPath "/lib/qt5/plugins" [ qtbase ]} \
+    )
   '';
 
   meta = with lib; {
