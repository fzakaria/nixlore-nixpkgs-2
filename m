From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hmmlearn: 0.2.8 -> 0.3.0
Date: Sun, 21 May 2023 06:54:49 +0000
Message-ID: <233161.patch.6d0603232881@nixpkgs.nixlore.dev>
In-Reply-To: <233161@nixpkgs.nixlore.dev>
References: <233161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233161/commits/6d0603232881864ca863dd921c2231aff876b4dd
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hmmlearn/hmmlearn/compare/0.2.8...13b56b2731716acf33fb13087fb0469c5558b320
---
 pkgs/development/python-modules/hmmlearn/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/hmmlearn/default.nix b/pkgs/development/python-modules/hmmlearn/default.nix
index 8097cc3b46b4..a7c673c38cad 100644
--- a/pkgs/development/python-modules/hmmlearn/default.nix
+++ b/pkgs/development/python-modules/hmmlearn/default.nix
@@ -1,5 +1,5 @@
 { lib
-, fetchurl
+, fetchPypi
 , buildPythonPackage
 , numpy
 , scikit-learn
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "hmmlearn";
-  version = "0.2.8";
+  version = "0.3.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
-  src = fetchurl {
-    url = "mirror://pypi/h/hmmlearn/${pname}-${version}.tar.gz";
-    hash = "sha256-aWkx49zmgBzJt4xin1QwYd1+tnpxFVsD0bOeoXKipfk=";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-0TqR6jaV34gUZePTYTLX7vToTUg/S6U4pLRuJLXqEA8=";
   };
 
   buildInputs = [
