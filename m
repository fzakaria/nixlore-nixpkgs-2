From: "Lucas Savva" <lucas@m1cr0man.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mailman-web-unstable: 2019-09-29 -> 2021-04-10
Date: Sun, 11 Apr 2021 12:52:42 +0000
Message-ID: <119135.patch.1ae59812d877@nixpkgs.nixlore.dev>
In-Reply-To: <119135@nixpkgs.nixlore.dev>
References: <119135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119135/commits/1ae59812d877407d55c2b6807a1831ea70a1ab28
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools-scm required as a build Input.

Upstream removed mailman_web.settings.base +
mailman_web.settings.mailman from mailman_web.settings.__init__.py
so now the imports in settings.py are explicit. Their
documentation on virtualenv installation specifies these too.
---
 nixos/modules/services/mail/mailman.nix |  3 ++-
 pkgs/servers/mail/mailman/web.nix       | 12 ++++++------
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index 832b496f31c9..a5b17be349ce 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -263,7 +263,8 @@ in {
       # settings_local.json is loaded.
       os.environ["SECRET_KEY"] = ""
 
-      from mailman_web.settings import *
+      from mailman_web.settings.base import *
+      from mailman_web.settings.mailman import *
 
       import json
 
diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
index 53fdf851cfe8..41553b8a7481 100644
--- a/pkgs/servers/mail/mailman/web.nix
+++ b/pkgs/servers/mail/mailman/web.nix
@@ -1,16 +1,16 @@
 { buildPythonPackage, lib, fetchgit, isPy3k
-, git, makeWrapper, sassc, hyperkitty, postorius, whoosh
+, git, makeWrapper, sassc, hyperkitty, postorius, whoosh, setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "mailman-web-unstable";
-  version = "2019-09-29";
+  version = "2021-04-10";
   disabled = !isPy3k;
 
   src = fetchgit {
     url = "https://gitlab.com/mailman/mailman-web";
-    rev = "d17203b4d6bdc71c2b40891757f57a32f3de53d5";
-    sha256 = "124cxr4vfi1ibgxygk4l74q4fysx0a6pga1kk9p5wq2yvzwg9z3n";
+    rev = "19a7abe27dd3bc39c0250440de073f0adecd4da1";
+    sha256 = "0h25140n2jaisl0ri5x7gdmbypiys8vlq8dql1zmaxvq459ybxkn";
     leaveDotGit = true;
   };
 
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   '';
 
   nativeBuildInputs = [ git makeWrapper ];
-  propagatedBuildInputs = [ hyperkitty postorius whoosh ];
+  propagatedBuildInputs = [ hyperkitty postorius whoosh setuptools-scm ];
 
   # Tries to check runtime configuration.
   doCheck = false;
@@ -39,6 +39,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Django project for Mailman 3 web interface";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ peti qyliss ];
+    maintainers = with maintainers; [ peti qyliss m1cr0man ];
   };
 }
