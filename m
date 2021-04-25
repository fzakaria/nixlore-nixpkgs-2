From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] docutils: 0.16 -> 0.17.1
Date: Sun, 25 Apr 2021 19:01:23 +0000
Message-ID: <120625.patch.78459891186a@nixpkgs.nixlore.dev>
In-Reply-To: <120625@nixpkgs.nixlore.dev>
References: <120625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120625/commits/78459891186af7cc32b0257c7abed69b59340ed9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docutils/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
index bae0acc1d45d..0ccd53a9cbdc 100644
--- a/pkgs/development/python-modules/docutils/default.nix
+++ b/pkgs/development/python-modules/docutils/default.nix
@@ -3,17 +3,16 @@
 , fetchPypi
 , buildPythonPackage
 , isPy3k
-, isPy38
 , python
 }:
 
 buildPythonPackage rec {
   pname = "docutils";
-  version = "0.16";
+  version = "0.17.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "c2de3a60e9e7d07be26b7f2b00ca0309c207e06c100f9cc2a94931fc75a478fc";
+    hash = "sha256-aGV30uTDI4C7UMuyL1de10LVgWjO436ZEXqFS82I8SU=";
   };
 
   # Only Darwin needs LANG, but we could set it in general.
@@ -30,8 +29,8 @@ buildPythonPackage rec {
   '';
 
   meta = with lib; {
-    description = "Python Documentation Utilities";
     homepage = "http://docutils.sourceforge.net/";
+    description = "Python Documentation Utilities";
     license = with licenses; [ publicDomain bsd2 psfl gpl3Plus ];
     maintainers = with maintainers; [ AndersonTorres ];
   };
