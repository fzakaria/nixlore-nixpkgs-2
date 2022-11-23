From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] sourcehut.gitsrht: 0.78.20 -> 0.81.2
Date: Wed, 23 Nov 2022 23:02:02 +0000
Message-ID: <202608.patch.178aeab60a51@nixpkgs.nixlore.dev>
In-Reply-To: <202608@nixpkgs.nixlore.dev>
References: <202608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202608/commits/178aeab60a51175d8adb618aaf756cc1619db769
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/sourcehut/git.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/sourcehut/git.nix b/pkgs/applications/version-management/sourcehut/git.nix
index 5d7478b9440b..0201ececd6de 100644
--- a/pkgs/applications/version-management/sourcehut/git.nix
+++ b/pkgs/applications/version-management/sourcehut/git.nix
@@ -9,20 +9,20 @@
 , unzip
 }:
 let
-  version = "0.78.20";
+  version = "0.81.2";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "git.sr.ht";
     rev = version;
-    sha256 = "sha256-rZsTtHobsgRVmMOjPa1fiKrPsNyFu/gOsmO0cTl5MqQ=";
+    sha256 = "sha256-jHr3tEDG9YQKkitTTNmzuOktFjucWCbBYjoNa56voIw=";
   };
 
   gitApi = buildGoModule ({
     inherit src version;
     pname = "gitsrht-api";
     modRoot = "api";
-    vendorSha256 = "sha256-cCs9FUBusaAou9w4TDOg8GKxhRcsPbSNcQpxvFH/+so=";
+    vendorSha256 = "sha256-b/t+lY3I40ZEPGJ04auZj1zmYBhO/MlO14rskRpop9c=";
   } // import ./fix-gqlgen-trimpath.nix { inherit unzip; });
 
   gitDispatch = buildGoModule {
@@ -75,7 +75,8 @@ buildPythonPackage rec {
   '';
 
   postInstall = ''
-    mkdir -p $out/bin
+    mkdir -p $out/bin $out/share/sql
+    cp schema.sql $out/share/sql/git-schema.sql
     ln -s ${gitApi}/bin/api $out/bin/gitsrht-api
     ln -s ${gitDispatch}/bin/gitsrht-dispatch $out/bin/gitsrht-dispatch
     ln -s ${gitKeys}/bin/gitsrht-keys $out/bin/gitsrht-keys
