From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.web: 0.51 -> 0.61, fix build
Date: Sat, 15 Aug 2020 22:53:15 +0000
Message-ID: <95538.patch.ed9d1286edd7@nixpkgs.nixlore.dev>
In-Reply-To: <95538@nixpkgs.nixlore.dev>
References: <95538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95538/commits/ed9d1286edd7df7d9fc543e7b4154c0ef126c8a3
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/web/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/web/default.nix b/pkgs/development/python-modules/web/default.nix
index 6749ed2b8386..26bdd6ab32ea 100644
--- a/pkgs/development/python-modules/web/default.nix
+++ b/pkgs/development/python-modules/web/default.nix
@@ -1,19 +1,20 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
-, isPy3k
+, cheroot
 }:
 
 buildPythonPackage rec {
-  version = "0.51";
+  version = "0.61";
   pname = "web.py";
-  disabled = isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "b50343941360984d37270186453bb897d13630028a739394fedf38f9cde2fd07";
+    sha256 = "1fycbq5v16sdcp3yw9az68fqs63mxr3klmf70gkx6v08xcd0iaf7";
   };
 
+  propagatedBuildInputs = [ cheroot ];
+
   meta = with stdenv.lib; {
     description = "Makes web apps";
     longDescription = ''
