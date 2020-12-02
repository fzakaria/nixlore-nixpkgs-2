From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] setuptools: don't tar again but keep source tree
Date: Wed, 02 Dec 2020 17:18:01 +0000
Message-ID: <105714.patch.fe58cddfd6b1@nixpkgs.nixlore.dev>
In-Reply-To: <105714@nixpkgs.nixlore.dev>
References: <105714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105714/commits/fe58cddfd6b168ae48fced7a342dbea6bca69a30
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for bootstrapping
---
 pkgs/development/python-modules/setuptools/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 9fab8747b67f..cfe291f40a1f 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -41,7 +41,8 @@ let
 
     installPhase = ''
       echo "Moving sdist..."
-      mv dist/${name} $out
+      mkdir -p $out
+      tar -xzf dist/${name} ${pname}-${version}.post0/* -C $out/ --strip-components=1
     '';
   };
 in buildPythonPackage rec {
