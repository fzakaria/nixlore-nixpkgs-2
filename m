From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pykakasi: fetch from the codeberg.org host
Date: Wed, 05 Apr 2023 13:38:40 +0000
Message-ID: <224821.patch.007de40bd180@nixpkgs.nixlore.dev>
In-Reply-To: <224821@nixpkgs.nixlore.dev>
References: <224821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224821/commits/007de40bd180ee45783dbbae494dd51dd355275c
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykakasi/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pykakasi/default.nix b/pkgs/development/python-modules/pykakasi/default.nix
index 9d70dd69f92c..d608cc2b5624 100644
--- a/pkgs/development/python-modules/pykakasi/default.nix
+++ b/pkgs/development/python-modules/pykakasi/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , deprecated
-, fetchFromGitHub
+, fetchFromGitea
 , importlib-metadata
 , jaconv
 , py-cpuinfo
@@ -19,7 +19,8 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.6";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "miurahr";
     repo = pname;
     rev = "refs/tags/v${version}";
@@ -59,8 +60,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python converter for Japanese Kana-kanji sentences into Kana-Roman";
-    homepage = "https://github.com/miurahr/pykakasi";
-    changelog = "https://github.com/miurahr/pykakasi/releases/tag/v${version}";
+    homepage = "https://codeberg.org/miurahr/pykakasi";
+    changelog = "https://codeberg.org/miurahr/pykakasi/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
