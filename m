From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sat, 26 Jun 2021 19:57:19 +0000
Message-ID: <128243.patch.ef8936100cd7@nixpkgs.nixlore.dev>
In-Reply-To: <128243@nixpkgs.nixlore.dev>
References: <128243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128243/commits/ef8936100cd7e077a701843eee2ea9fa2f723c2f
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pufferpanel/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
index d90f1cbcc25e..67529b7d5bb8 100644
--- a/pkgs/servers/pufferpanel/default.nix
+++ b/pkgs/servers/pufferpanel/default.nix
@@ -26,12 +26,11 @@ buildGoModule rec {
   # Getting the frontend to build in the Nix environment fails even
   # with all the proper node_modules populated. To work around this,
   # we just download the built frontend and package that.
-  frontend = fetchzip
-    {
-      url = "https://github.com/PufferPanel/PufferPanel/releases/download/v${version}/pufferpanel_${version}_linux_arm64.zip";
-      sha256 = "0phbf4asr0dns7if84crx05kfgr44yaxrbsbihdywbhh2mb16052";
-      stripRoot = false;
-    } + "/www";
+  frontend = fetchzip {
+    url = "https://github.com/PufferPanel/PufferPanel/releases/download/v${version}/pufferpanel_${version}_linux_arm64.zip";
+    sha256 = "0phbf4asr0dns7if84crx05kfgr44yaxrbsbihdywbhh2mb16052";
+    stripRoot = false;
+  } + "/www";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -46,7 +45,8 @@ buildGoModule rec {
     mv $out/bin/cmd $out/bin/pufferpanel
     wrapProgram "$out/bin/pufferpanel" \
       --set PUFFER_PANEL_EMAIL_TEMPLATES $out/share/pufferpanel/templates/emails.json \
-      --set GIN_MODE release --set PUFFER_PANEL_WEB_FILES $out/share/pufferpanel/www \
+      --set GIN_MODE release \
+      --set PUFFER_PANEL_WEB_FILES $out/share/pufferpanel/www \
       --prefix PATH : ${lib.makeBinPath pathDeps}
   '';
 
