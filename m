From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rstudio: fix desktop icon
Date: Fri, 05 Nov 2021 20:21:13 +0000
Message-ID: <144791.patch.480285a39e1e@nixpkgs.nixlore.dev>
In-Reply-To: <144791@nixpkgs.nixlore.dev>
References: <144791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144791/commits/480285a39e1ed10a384c1a9231720312542ed551
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index 3ccdd70c455c..62c3a93f76b4 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -168,8 +168,8 @@ mkDerivation rec {
   '';
 
   postInstall = ''
-    mkdir -p $out/share/icons $out/bin
-    ln $out/lib/rstudio/rstudio.png $out/share/icons
+    mkdir -p $out/share/icons/hicolor/48x48/apps $out/bin
+    ln $out/lib/rstudio/rstudio.png $out/share/icons/hicolor/48x48/apps
 
     for f in {diagnostics,rpostback,rstudio}; do
       ln -s $out/lib/rstudio/bin/$f $out/bin
