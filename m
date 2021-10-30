From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] pythonPackages.livestreamer: switch to fetchFromGitHub
Date: Sat, 30 Oct 2021 14:59:25 +0000
Message-ID: <143850.patch.82c95c2393d4@nixpkgs.nixlore.dev>
In-Reply-To: <143850@nixpkgs.nixlore.dev>
References: <143850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143850/commits/82c95c2393d48245ca25372fe82af1bda5cca3e1
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/livestreamer/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/livestreamer/default.nix b/pkgs/development/python-modules/livestreamer/default.nix
index b77cf430717c..03ab7ebd8327 100644
--- a/pkgs/development/python-modules/livestreamer/default.nix
+++ b/pkgs/development/python-modules/livestreamer/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , pkgs
+, fetchFromGitHub
 , isPyPy
 , pycrypto
 , requests
@@ -14,9 +15,11 @@ buildPythonPackage rec {
   pname = "livestreamer";
   disabled = isPyPy;
 
-  src = pkgs.fetchurl {
-    url = "https://github.com/chrippa/livestreamer/archive/v${version}.tar.gz";
-    sha256 = "1fp3d3z2grb1ls97smjkraazpxnvajda2d1g1378s6gzmda2jvjd";
+  src = fetchFromGitHub {
+    owner = "chrippa";
+    repo = "livestreamer";
+    rev = "v1.12.2";
+    sha256 = "sha256-PqqyBh+oMmu7Ynly3fqx/+6mQYX+6SpI0Okj2O+YLz0=";
   };
 
   nativeBuildInputs = [ pkgs.makeWrapper ];
