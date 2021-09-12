From: "Derek Kulinski" <derek.kulinski@teradata.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-swag: enable automatic updating
Date: Sun, 12 Sep 2021 23:29:27 +0000
Message-ID: <137590.patch.07d0e25b49ca@nixpkgs.nixlore.dev>
In-Reply-To: <137590@nixpkgs.nixlore.dev>
References: <137590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137590/commits/07d0e25b49ca818902bfa57bbef8bb57693979d2
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-swag/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/go-swag/default.nix b/pkgs/development/tools/go-swag/default.nix
index 5211a2e3293b..35cf10f4d784 100644
--- a/pkgs/development/tools/go-swag/default.nix
+++ b/pkgs/development/tools/go-swag/default.nix
@@ -1,4 +1,4 @@
-{ buildGoModule, fetchFromGitHub, lib }:
+{ buildGoModule, common-updater-scripts, fetchFromGitHub, genericUpdater, lib }:
 
 buildGoModule rec {
   pname = "go-swag";
@@ -15,6 +15,15 @@ buildGoModule rec {
 
   subPackages = [ "cmd/swag" ];
 
+   passthru = {
+     updateScript = genericUpdater {
+       inherit pname version;
+       versionLister = "${common-updater-scripts}/bin/list-git-tags ${src.meta.homepage}";
+       rev-prefix = "v";
+       ignoredVersions = ".(rc|beta).*";
+     };
+   };
+
   meta = with lib; {
     description = "Automatically generate RESTful API documentation with Swagger 2.0 for Go";
     homepage = "https://github.com/swaggo/swag";
