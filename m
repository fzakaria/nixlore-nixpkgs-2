From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3.pkgs.blockchain: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:18 +0000
Message-ID: <150251.patch.3322351b1db1@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/3322351b1db1c582c2575e561b3245909b229e36
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/blockchain/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/blockchain/default.nix b/pkgs/development/python-modules/blockchain/default.nix
index e6d523c3c7b8..2e9ba419bb1e 100644
--- a/pkgs/development/python-modules/blockchain/default.nix
+++ b/pkgs/development/python-modules/blockchain/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , future
 }:
 
@@ -8,9 +8,11 @@ buildPythonPackage rec {
   pname = "blockchain";
   version = "1.4.4";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1qpbmz6dk5gx1996dswpipwhj6sp5j0dlfap012l46zqnvmkxanv";
+  src = fetchFromGitHub {
+     owner = "blockchain";
+     repo = "api-v1-client-python";
+     rev = "1.4.4";
+     sha256 = "1ijxfb6jr5wr0vv0p0l2kvq4n2bbjikkcb6iyfgqyqv07qjdqnhx";
   };
 
   postPatch = ''
