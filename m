From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3.pkgs.ciscomobilityexpress: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:36 +0000
Message-ID: <150251.patch.487f342e13ab@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/487f342e13ab73011462048079cdf6cf975553cf
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/ciscomobilityexpress/default.nix    | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ciscomobilityexpress/default.nix b/pkgs/development/python-modules/ciscomobilityexpress/default.nix
index d48ba03ad537..81430fa36fcc 100644
--- a/pkgs/development/python-modules/ciscomobilityexpress/default.nix
+++ b/pkgs/development/python-modules/ciscomobilityexpress/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , requests
 , python
 }:
@@ -9,9 +9,11 @@ buildPythonPackage rec {
   pname = "ciscomobilityexpress";
   version = "1.0.2";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "d8787245598e8371a83baa4db1df949d8a942c43f13454fa26ee3b09c3ccafc0";
+  src = fetchFromGitHub {
+     owner = "fbradyirl";
+     repo = "ciscomobilityexpress";
+     rev = "v1.0.2";
+     sha256 = "0mg1r07z1lqb06426zj8pdc7mxzmch04s3408i88bfm60piwpvqc";
   };
 
   propagatedBuildInputs = [ requests ];
