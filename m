From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python39Packages.pyramid: remove doCheck condition
Date: Thu, 07 Oct 2021 18:47:00 +0000
Message-ID: <140875.patch.ec7ec7db7d39@nixpkgs.nixlore.dev>
In-Reply-To: <140875@nixpkgs.nixlore.dev>
References: <140875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140875/commits/ec7ec7db7d39dc58afb8463385514c9b7b7a9999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.5 is no longer supported.
---
 pkgs/development/python-modules/pyramid/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyramid/default.nix b/pkgs/development/python-modules/pyramid/default.nix
index d82a3dd7f5cd..9da88fee1538 100644
--- a/pkgs/development/python-modules/pyramid/default.nix
+++ b/pkgs/development/python-modules/pyramid/default.nix
@@ -29,10 +29,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ hupper pastedeploy plaster plaster-pastedeploy repoze_lru translationstring venusian webob zope_deprecation zope_interface ];
 
-  # Failing tests
-  # https://github.com/Pylons/pyramid/issues/1899
-  doCheck = !isPy35;
-
   pythonImportsCheck = [ "pyramid" ];
 
   meta = with lib; {
