From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sticky: fix updateScript
Date: Sat, 10 Sep 2022 11:26:30 +0000
Message-ID: <190662.patch.6bc326f08d16@nixpkgs.nixlore.dev>
In-Reply-To: <190662@nixpkgs.nixlore.dev>
References: <190662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190662/commits/6bc326f08d163074800f8fc16731436eedc44fb6
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sticky/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/misc/sticky/default.nix b/pkgs/applications/misc/sticky/default.nix
index 98c844c696ce..9710399ab635 100644
--- a/pkgs/applications/misc/sticky/default.nix
+++ b/pkgs/applications/misc/sticky/default.nix
@@ -7,6 +7,7 @@
 , gspell
 , gtk3
 , gobject-introspection
+, gitUpdater
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -73,6 +74,13 @@ python3.pkgs.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
+  passthru = {
+    updateScript = gitUpdater {
+      inherit pname version;
+      ignoredVersions = ''master.*'';
+    };
+  };
+
   meta = with lib; {
     description = "A sticky notes app for the linux desktop";
     homepage = "https://github.com/linuxmint/sticky";
