From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3.pkgs.blessings: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:16 +0000
Message-ID: <150251.patch.57ab2eb4319a@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/57ab2eb4319a46a566948361deb47ea381039200
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/blessings/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/blessings/default.nix b/pkgs/development/python-modules/blessings/default.nix
index 00b7fd9a63d7..7b8c6c5cbeb1 100644
--- a/pkgs/development/python-modules/blessings/default.nix
+++ b/pkgs/development/python-modules/blessings/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , six
 , nose
 }:
@@ -9,9 +9,11 @@ buildPythonPackage rec {
   pname = "blessings";
   version = "1.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "98e5854d805f50a5b58ac2333411b0482516a8210f23f43308baeb58d77c157d";
+  src = fetchFromGitHub {
+     owner = "erikrose";
+     repo = "blessings";
+     rev = "1.7";
+     sha256 = "0g6fqywhkww5pqgyxwmlahj0g0lh96vph0qm2661mmf788nbyc7y";
   };
 
   # 4 failing tests, 2to3
