From: "Gregor Grigorjan" <gregor@grigorjan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-displays: add desktop file
Date: Mon, 11 Sep 2023 13:30:02 +0000
Message-ID: <254559.patch.c393a3572341@nixpkgs.nixlore.dev>
In-Reply-To: <254559@nixpkgs.nixlore.dev>
References: <254559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254559/commits/c393a35723416dc13a5a513ff9990eadecc98fea
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nwg-displays/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
index f0fc2b1bb368..1f4e196757cf 100644
--- a/pkgs/applications/misc/nwg-displays/default.nix
+++ b/pkgs/applications/misc/nwg-displays/default.nix
@@ -46,6 +46,12 @@ python310Packages.buildPythonApplication rec {
 
   dontWrapGApps = true;
 
+  postInstall = ''
+    mkdir -p $out/share/pixmaps/ $out/share/applications/
+    cp nwg-displays.svg $out/share/pixmaps/
+    cp nwg-displays.desktop $out/share/applications/
+  '';
+
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}");
   '';
