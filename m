From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Remove postCheck
Date: Fri, 22 May 2020 16:09:44 +0000
Message-ID: <88613.patch.60df53f16be5@nixpkgs.nixlore.dev>
In-Reply-To: <88613@nixpkgs.nixlore.dev>
References: <88613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88613/commits/60df53f16be5b65b77476d18a693b86986d2078a
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/virtualenv/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index 2712cf0a5083..fee32dead859 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -43,13 +43,6 @@ buildPythonPackage rec {
     importlib-metadata
   ];
 
-  # TODO: remove this once https://github.com/NixOS/nixpkgs/issues/81441 is solved
-  postCheck = ''
-    for pycache in $(find $out -name __pycache__) ; do
-      rm -fr ''${pycache}
-    done
-  '';
-
   meta = {
     description = "A tool to create isolated Python environments";
     homepage = "http://www.virtualenv.org";
