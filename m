From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.karton-dashboard: Fix build
Date: Sat, 20 Aug 2022 10:19:56 +0000
Message-ID: <187574.patch.11213ea7f0dc@nixpkgs.nixlore.dev>
In-Reply-To: <187574@nixpkgs.nixlore.dev>
References: <187574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187574/commits/11213ea7f0dc46a7e34d9ec0bb63f20b052bedf5
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/karton-dashboard/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/karton-dashboard/default.nix b/pkgs/development/python-modules/karton-dashboard/default.nix
index 8ac4f1022d81..be503783b80b 100644
--- a/pkgs/development/python-modules/karton-dashboard/default.nix
+++ b/pkgs/development/python-modules/karton-dashboard/default.nix
@@ -35,7 +35,8 @@ buildPythonPackage rec {
     substituteInPlace requirements.txt \
       --replace "Flask==2.0.3" "Flask" \
       --replace "networkx==2.6.3" "networkx" \
-      --replace "prometheus_client==0.11.0" "prometheus_client"
+      --replace "prometheus_client==0.11.0" "prometheus_client" \
+      --replace "mistune==0.8.4" "mistune"
   '';
 
   # Project has no tests. pythonImportsCheck requires MinIO configuration
