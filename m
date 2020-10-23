From: "marius david" <mariusdavid@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-workspace: add glib-networking and gstreamer as dependancies
Date: Fri, 23 Oct 2020 16:45:42 +0000
Message-ID: <101477.patch.c6b67149fdd6@nixpkgs.nixlore.dev>
In-Reply-To: <101477@nixpkgs.nixlore.dev>
References: <101477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101477/commits/c6b67149fdd6761fc39afa6948e5c78531adb95c
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/plasma-workspace/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
index 8df146068cf2..7b570eca8ac7 100644
--- a/pkgs/desktops/plasma-5/plasma-workspace/default.nix
+++ b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
@@ -16,6 +16,8 @@
 
   qtgraphicaleffects, qtquickcontrols, qtquickcontrols2, qtscript, qttools,
   qtwayland, qtx11extras,
+
+  wrapGAppsHook, glib-networking, gst_all_1,
 }:
 
 let inherit (lib) getBin getLib; in
@@ -35,6 +37,7 @@ mkDerivation {
     kholidays kquickcharts appstream-qt
 
     qtgraphicaleffects qtquickcontrols qtquickcontrols2 qtscript qtwayland qtx11extras
+    wrapGAppsHook glib-networking gst_all_1.gstreamer
   ];
   propagatedUserEnvPkgs = [ qtgraphicaleffects ];
   outputs = [ "out" "dev" ];
