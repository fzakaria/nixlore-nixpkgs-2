From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] sourcehut.metasrht: 0.61.3 -> 0.63.1
Date: Wed, 23 Nov 2022 23:02:07 +0000
Message-ID: <202608.patch.bce019e8b33b@nixpkgs.nixlore.dev>
In-Reply-To: <202608@nixpkgs.nixlore.dev>
References: <202608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202608/commits/bce019e8b33bdf19d4fbc31846ff450acb128a1a
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/sourcehut/meta.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/sourcehut/meta.nix b/pkgs/applications/version-management/sourcehut/meta.nix
index 205409bb4d94..b7bf10167cc4 100644
--- a/pkgs/applications/version-management/sourcehut/meta.nix
+++ b/pkgs/applications/version-management/sourcehut/meta.nix
@@ -19,13 +19,13 @@
 , unzip
 }:
 let
-  version = "0.61.3";
+  version = "0.63.1";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "meta.sr.ht";
     rev = version;
-    hash = "sha256-wMcpdRSRvxYEV163mdTGOemk62gljua89SOtwe6qGXU=";
+    hash = "sha256-pcgUsxPvM+MFNEeCGmmmkvsyCNqsLH7jaVtPzMSiSNg=";
   };
 
   metasrht-api = buildGoModule ({
@@ -67,7 +67,8 @@ buildPythonPackage rec {
   '';
 
   postInstall = ''
-    mkdir -p $out/bin
+    mkdir -p $out/bin $out/share/sql
+    cp schema.sql $out/share/sql/meta-schema.sql
     ln -s ${metasrht-api}/bin/api $out/bin/metasrht-api
   '';
 
