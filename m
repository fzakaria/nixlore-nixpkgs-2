From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] sourcehut.buildsrht: 0.83.0 -> 0.83.1
Date: Wed, 23 Nov 2022 23:02:00 +0000
Message-ID: <202608.patch.6d326674b1b6@nixpkgs.nixlore.dev>
In-Reply-To: <202608@nixpkgs.nixlore.dev>
References: <202608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202608/commits/6d326674b1b6ed8cf2fa2b323b0da61dabb46275
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/sourcehut/builds.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/sourcehut/builds.nix b/pkgs/applications/version-management/sourcehut/builds.nix
index 20d4d463a093..50efa6b93ecf 100644
--- a/pkgs/applications/version-management/sourcehut/builds.nix
+++ b/pkgs/applications/version-management/sourcehut/builds.nix
@@ -10,15 +10,16 @@
 , ansi2html
 , python
 , unzip
+, tinycss2
 }:
 let
-  version = "0.83.0";
+  version = "0.83.1";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "builds.sr.ht";
     rev = version;
-    hash = "sha256-u/y+sYu/09LypWI/ngghbge5SvkuLQpray10j0SjlOo=";
+    hash = "sha256-uEuhKLnCQx5LBwO+lchtWVwBUMFOqWfC6ptLMP+Guws=";
   };
 
   buildsrht-api = buildGoModule ({
@@ -51,6 +52,7 @@ buildPythonPackage rec {
     pyyaml
     markdown
     ansi2html
+    tinycss2
   ];
 
   preBuild = ''
@@ -61,7 +63,9 @@ buildPythonPackage rec {
   postInstall = ''
     mkdir -p $out/lib
     mkdir -p $out/bin/builds.sr.ht
+    mkdir -p $out/share/sql
 
+    cp schema.sql $out/share/sql/builds-schema.sql
     cp -r images $out/lib
     cp contrib/submit_image_build $out/bin/builds.sr.ht
     ln -s ${buildsrht-api}/bin/api $out/bin/buildsrht-api
