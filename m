From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.impacket: 0.10.0 -> 0.11.0
Date: Sun, 13 Aug 2023 11:05:04 +0000
Message-ID: <248901.patch.61a87b71a209@nixpkgs.nixlore.dev>
In-Reply-To: <248901@nixpkgs.nixlore.dev>
References: <248901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248901/commits/61a87b71a20979b2ab50255da12cdfdb2acb4abb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fortra/impacket/releases/tag/impacket_0_11_0
---
 pkgs/development/python-modules/impacket/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/impacket/default.nix b/pkgs/development/python-modules/impacket/default.nix
index 3e5db5b39678..ea84a200ed7c 100644
--- a/pkgs/development/python-modules/impacket/default.nix
+++ b/pkgs/development/python-modules/impacket/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
-, chardet
+, charset-normalizer
+, dsinternals
 , fetchPypi
 , flask
 , ldapdomaindump
@@ -14,18 +15,19 @@
 
 buildPythonPackage rec {
   pname = "impacket";
-  version = "0.10.0";
+  version = "0.11.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-uOsCCiy7RxRmac/jHGS7Ln1kmdBJxJPWQYuXFvXHRYM=";
+    hash = "sha256-7kA5tNKu3o9fZEeLxZ+qyGA2eWviTeqNwY8An7CQXko=";
   };
 
   propagatedBuildInputs = [
-    chardet
+    charset-normalizer
+    dsinternals
     flask
     ldapdomaindump
     pyasn1
