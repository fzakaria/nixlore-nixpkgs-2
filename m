From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3.pkgs.banal: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:04:57 +0000
Message-ID: <150251.patch.e61435392ea3@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/e61435392ea3121bed97c19526aa9b3173697c11
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/banal/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/banal/default.nix b/pkgs/development/python-modules/banal/default.nix
index 793de7d3a765..2a8e24c4ac4b 100644
--- a/pkgs/development/python-modules/banal/default.nix
+++ b/pkgs/development/python-modules/banal/default.nix
@@ -1,14 +1,16 @@
 { lib
-, fetchPypi
+, fetchFromGitHub
 , buildPythonPackage
 }:
 buildPythonPackage rec {
   pname = "banal";
   version = "1.0.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "2fe02c9305f53168441948f4a03dfbfa2eacc73db30db4a93309083cb0e250a5";
+  src = fetchFromGitHub {
+     owner = "pudo";
+     repo = "banal";
+     rev = "1.0.6";
+     sha256 = "19042ka89czaic3sm1aj5014xvw854id6yy9z07msmymmz5l9cqx";
   };
 
   # no tests
