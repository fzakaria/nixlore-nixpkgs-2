From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ghp-import: explicitly disable unit tests
Date: Mon, 26 Apr 2021 21:57:04 +0000
Message-ID: <120794.patch.2ea55187144e@nixpkgs.nixlore.dev>
In-Reply-To: <120794@nixpkgs.nixlore.dev>
References: <120794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120794/commits/2ea55187144e129bda5eb06e5603144db7ea3e8a
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ghp-import/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghp-import/default.nix b/pkgs/development/python-modules/ghp-import/default.nix
index ca7f0a87b9b9..d9ff92a7d66d 100644
--- a/pkgs/development/python-modules/ghp-import/default.nix
+++ b/pkgs/development/python-modules/ghp-import/default.nix
@@ -13,10 +13,13 @@ buildPythonPackage rec {
     hash = "sha256-wiqc4Qw3dT4miNFk12WnANrkuNefptsKLDEyuniBiU8=";
   };
 
-  pythonImportsCheck = [ "ghp_import" ];
-
   propagatedBuildInputs = [ dateutil ];
 
+  # Does not include any unit tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "ghp_import" ];
+
   meta = with lib; {
     description = "Copy your docs directly to the gh-pages branch";
     homepage = "https://github.com/c-w/ghp-import";
