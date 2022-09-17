From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgcli: use psycopg3
Date: Sat, 17 Sep 2022 12:59:29 +0000
Message-ID: <191654.patch.c85040af5cfc@nixpkgs.nixlore.dev>
In-Reply-To: <191654@nixpkgs.nixlore.dev>
References: <191654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191654/commits/c85040af5cfcd191afac5db6ec122dcfa65ebc1d
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pgcli 3.5.0 supports psycopg 3
---
 pkgs/development/python-modules/pgcli/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pgcli/default.nix b/pkgs/development/python-modules/pgcli/default.nix
index 19215087742d..0e193d4c5c69 100644
--- a/pkgs/development/python-modules/pgcli/default.nix
+++ b/pkgs/development/python-modules/pgcli/default.nix
@@ -1,11 +1,12 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
 , cli-helpers
 , click
 , configobj
 , prompt-toolkit
-, psycopg2
+, psycopg
 , pygments
 , sqlparse
 , pgspecial
@@ -28,17 +29,12 @@ buildPythonPackage rec {
     sha256 = "sha256-zESNlRWfwJA9NhgpkneKCW7aV1LWYNR2cTg8jiv2M/E=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "pgspecial>=1.13.1,<2.0.0" "pgspecial>=1.13.1"
-  '';
-
   propagatedBuildInputs = [
     cli-helpers
     click
     configobj
     prompt-toolkit
-    psycopg2
+    psycopg
     pygments
     sqlparse
     pgspecial
